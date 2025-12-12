module Vedacao(AtivaCQ, isZero, QtdRolhas, rst, StartStop, Vedar, add, Clk);
	input rst, StartStop, Vedar, Clk, add;
	output AtivaCQ;
	output reg isZero;
	output [6:0]QtdRolhas;
	
	reg isFive, Repor;
	wire [6:0]armazem;
	wire J0, J1, Q0, Q1, QB0, QB1, decresceDispenser;
	wire [6:0]ValorPreset;
	wire [6:0]QTDD;
	
	assign ValorPreset = rst ? 7'd60 : 7'd20;
	
	ContadorDecrescente ContInterno(
	.botao(Vedar),
	.somaUm(add),
	.clk(Clk),
	.PL(rst | Repor),
	.P(ValorPreset),
	.S(QtdRolhas));
	
	always @(*) begin
        isZero = 0;
        isFive = 0;
        
        if (QtdRolhas == 7'd0) begin
            isZero = 1'b1;
        end else if (QtdRolhas == 7'd5) begin
            isFive = 1'b1;
        end
    end
	
	assign J0 = ~isZero & QB0 & (isFive ^~ Q1);
	assign J1 = ~isZero & isFive & QB1 & QB0;

	 FlipFlopJK FF0(
    .CLK(Clk),
    .J(J0),
    .K(1'b1),
    .PRE(1'b0),
    .CLR(rst),
    .Q(Q0),
    .Q_BAR(QB0));
	 
	 FlipFlopJK FF1(
    .CLK(Clk),
    .J(J1),
    .K(1'b1),
    .PRE(1'b0),
    .CLR(rst),
    .Q(Q1),
    .Q_BAR(QB1));
	 
	 // Tradução: "Ativa o CQ se mandaram Vedar E a máquina não estava bloqueada (Zero ou Cinco)"
	 assign AtivaCQ = Vedar & (~isZero) & (~isFive);
	 //assign AtivaCQ = ~isZero & QB1 & (isFive ^~ Q0);
	 
	 always @(*) begin
		if (isFive && QTDD >= 7'd15) begin
			Repor = 1'b1;
		end else begin
			Repor = 1'b0;
		end
	end
	 
	 Dispenser ds1(
	 .Qtdd(QTDD), 
	 .Clk(Clk), 
	 .Decresce(Repor),
	 .rst(rst),
	 .DAPUM(add));
	 
endmodule