module ContadorDecrescente(
    input botao,        // Botão de Subtração
    input somaUm,       // Botão de Soma
    input clk,          // Clock do sistema (ex: 50MHz)
    input PL,           // Parallel Load
    input [6:0] P,      // Valor de Load
    output [6:0] S      // Saída
);

    // --- 1. SINCRONIZAÇÃO E DETECÇÃO DE BORDA ---
    reg Btn_atual, Btn_anterior;
    reg SmU_atual, SmU_anterior;

    always @(posedge clk) begin
        // Atualiza registradores de deslocamento para detectar borda
        Btn_atual    <= botao;
        Btn_anterior <= Btn_atual;
        
        SmU_atual    <= somaUm;
        SmU_anterior <= SmU_atual;
    end

    // Um pulso que dura exatamente 1 clock quando o botão é apertado
    // (Atual é 1 e Anterior era 0)
    wire pulse_sub = (Btn_atual && !Btn_anterior);
    wire pulse_add = (SmU_atual && !SmU_anterior);
    
    // Sinal geral de que algo deve acontecer
    wire acao_habilitada = pulse_sub || pulse_add;

    wire [6:0] S_interno;
    wire [6:0] Q_BARJK;

    // --- 2. LÓGICA DE PRESET E CLEAR ---
    wire [6:0] PreAND, ClrAND;
    assign PreAND = PL ? P : 7'b0;
    assign ClrAND = PL ? ~P : 7'b0;

    // --- 3. LÓGICA DE CONTAGEM (COMBINACIONAL) ---
    reg [5:0] ANDJK;  
    reg Enable;       
    
    always @(*) begin
        // Padrão: Se nada for apertado, J e K devem ser 0 (Hold state)
        Enable = 1'b0;
        ANDJK  = 6'b0;

        // Se detectamos um pulso de SOMA
        if (pulse_add) begin
            // TRAVA DE TETO: Se for >= 99, mantém zero (não faz nada)
            if (S_interno < 7'd99) begin
                Enable   = 1'b1; // Habilita o bit 0
                ANDJK[0] = S_interno[0];
                ANDJK[1] = S_interno[0] & S_interno[1];
                ANDJK[2] = ANDJK[1]     & S_interno[2];
                ANDJK[3] = ANDJK[2]     & S_interno[3];
                ANDJK[4] = ANDJK[3]     & S_interno[4];
                ANDJK[5] = ANDJK[4]     & S_interno[5];
            end
        end 
        // Se detectamos um pulso de SUBTRAÇÃO
        else if (pulse_sub) begin
            // TRAVA DE CHÃO: Se for 0, mantém zero
            if (S_interno > 7'd0) begin
                Enable   = 1'b1;
                ANDJK[0] = Q_BARJK[0];
                ANDJK[1] = Q_BARJK[0] & Q_BARJK[1];
                ANDJK[2] = ANDJK[1]     & Q_BARJK[2];
                ANDJK[3] = ANDJK[2]     & Q_BARJK[3];
                ANDJK[4] = ANDJK[3]     & Q_BARJK[4];
                ANDJK[5] = ANDJK[4]     & Q_BARJK[5];
            end
        end
    end
    
    // --- 4. FLIP-FLOPS JK (CONEXÃO SÍNCRONA) ---
    // MUDANÇA CRÍTICA: O Clock agora é o 'clk' do sistema.
    // A lógica de controle (J/K) só fica ativa por 1 ciclo graças aos pulses.
    
    FlipFlopJK FFJK0(.CLK(clk), .J(Enable),   .K(Enable),   .PRE(PreAND[0]), .CLR(ClrAND[0]), .Q(S_interno[0]), .Q_BAR(Q_BARJK[0]));
    FlipFlopJK FFJK1(.CLK(clk), .J(ANDJK[0]), .K(ANDJK[0]), .PRE(PreAND[1]), .CLR(ClrAND[1]), .Q(S_interno[1]), .Q_BAR(Q_BARJK[1]));
    FlipFlopJK FFJK2(.CLK(clk), .J(ANDJK[1]), .K(ANDJK[1]), .PRE(PreAND[2]), .CLR(ClrAND[2]), .Q(S_interno[2]), .Q_BAR(Q_BARJK[2]));
    FlipFlopJK FFJK3(.CLK(clk), .J(ANDJK[2]), .K(ANDJK[2]), .PRE(PreAND[3]), .CLR(ClrAND[3]), .Q(S_interno[3]), .Q_BAR(Q_BARJK[3]));
    FlipFlopJK FFJK4(.CLK(clk), .J(ANDJK[3]), .K(ANDJK[3]), .PRE(PreAND[4]), .CLR(ClrAND[4]), .Q(S_interno[4]), .Q_BAR(Q_BARJK[4]));
    FlipFlopJK FFJK5(.CLK(clk), .J(ANDJK[4]), .K(ANDJK[4]), .PRE(PreAND[5]), .CLR(ClrAND[5]), .Q(S_interno[5]), .Q_BAR(Q_BARJK[5]));
    FlipFlopJK FFJK6(.CLK(clk), .J(ANDJK[5]), .K(ANDJK[5]), .PRE(PreAND[6]), .CLR(ClrAND[6]), .Q(S_interno[6]), .Q_BAR(Q_BARJK[6]));
    
    assign S = S_interno;

endmodule