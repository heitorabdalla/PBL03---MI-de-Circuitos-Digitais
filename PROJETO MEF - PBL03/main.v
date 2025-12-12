module main(
	input StartStop,
	input Clk,
	input GExiste,
	input Cheia,
	input Aprovado,
	input Reprovado,
	input Rst,
	input AddRolha,
	output Enchendo,
	output Motor,
	output Alarme,
	output Descarte,
	output Garrafa,
	output Abilitado,
	output [5:0]a,
	output [5:0]b,
	output [5:0]c,
	output [5:0]d,
	output [5:0]e,
	output [5:0]f,
	output [5:0]g );

	wire P0FIM, P1FIM, P2FIM, PulsoUnico;
	wire [3:0]UNIGRRF;
	wire [3:0]DZGRRF;
	wire [6:0]Rolhas;
	wire [3:0]RUnid;
	wire [3:0]RDez;
	
	wire [3:0]GUnid;
	wire [3:0]GDez;
	
	wire [3:0]GDZUnid;
	wire [3:0]GDZDez;
	
	wire Reset10Duzias;
   wire GlobalReset;
	
	assign Motor = ~Garrafa & ~Alarme;

   assign Reset10Duzias = (DZGRRF == 4'd10);
   assign GlobalReset = ~Rst | Reset10Duzias;
	
   wire VirouStart = PulsoUnico & (~Abilitado); 
   wire ResetGeral = GlobalReset | VirouStart;
	
	/* QUALQUER PROBLEMA DEVE REMOVER LÓGICA DO RESET GERAL OU DO START/STOP */
	
	FlipFlopJK MemoriaDaGarrafa(
		.CLK(ClkControlado),              // Clock do sistema
		.J(GExiste & ~Garrafa), // SE apertar a chave -> Vai para 1 e FICA lá
		.K(P2FIM | Descarte),   // SE apertar a outra -> Vai para 0
		.PRE(1'b0),
		.CLR(ResetGeral),              // Reset geral também apaga
		.Q(Garrafa),
		.Q_BAR()
	);
	
	wire clk;
	wire ClkControlado = clk & Abilitado;
	
	Divisor50MHz div(
	.clk(Clk),
	.saida(clk));
	
	wire BtnComDebounce;
	reg btn_prev;

	// 1. O registro de memória (Guarda o passado)
	always @(posedge clk) begin
		 btn_prev <= BtnComDebounce; // "Tira uma foto" do botão a cada clock
	end
	
	assign PulsoUnico = BtnComDebounce & (~btn_prev);
	
	Debouncer Dbc(
	.clk(Clk),
	.btn_in(StartStop),
	.btn_out(BtnComDebounce));
	
	FlipFlopJK LigarSistemas(
		.CLK(clk),              // Clock do sistema
		.J(BtnComDebounce), // SE apertar a chave -> Vai para 1 e FICA lá
		.K(BtnComDebounce),   // SE apertar a outra -> Vai para 0
		.PRE(1'b0),
		.CLR(~Rst),              // Reset geral também apaga
		.Q(Abilitado),
		.Q_BAR()
	);
	
	Enchimento Processo0(
	.Enchendo(Enchendo),
	.Finalizado(P0FIM),
	.rst(ResetGeral),
	.GExists(Garrafa),
	.Sensor(Cheia),
	.Clk(ClkControlado));
	
	Vedacao Processo1(
	.AtivaCQ(P1FIM),
	.isZero(Alarme),
	.QtdRolhas(Rolhas),
	.rst(ResetGeral),
	.StartStop(Abilitado),
	.Vedar(P0FIM),
	.add(AddRolha),
	.Clk(ClkControlado));
	
	CQ Processo2(
	.finalizado(P2FIM),
	.descarte(Descarte),
	.pulso(P1FIM),
	.aprovar(Aprovado),
	.desaprovado(Reprovado),
	.Clk(ClkControlado),
	.rst(ResetGeral));
	
	ContadorAteDez ContGrrf(
	.S(DZGRRF),
	.Unid(UNIGRRF),
	.Btn(P2FIM),
	.rst(ResetGeral));

	
	// DISPLAY ROLHAS ---------------
	DoubleDabble ConversorR(
		.Unidades(RUnid),
		.Dezenas(RDez),
		.Binary({1'b0,Rolhas}) 
	);
	
	SegmentsDisplay Disp0UNI(
		.a(a[0]),
		.b(b[0]),
		.c(c[0]),
		.d(d[0]),
		.e(e[0]),
		.f(f[0]),
		.g(g[0]),
		.Ent(RUnid)
	);
	
	SegmentsDisplay Disp0DEZ(
		.a(a[1]),
		.b(b[1]),
		.c(c[1]),
		.d(d[1]),
		.e(e[1]),
		.f(f[1]),
		.g(g[1]),
		.Ent(RDez)
	);
	
	// DISPLAY GARRAFAS UNIDADES ------------------------
	
	DoubleDabble ConversorG(
		.Unidades(GUnid),
		.Dezenas(GDez),
		.Binary({1'b0, UNIGRRF}) // COLOCAR ENTRADA
	);
	
	SegmentsDisplay Disp1UNI(
		.a(a[2]),
		.b(b[2]),
		.c(c[2]),
		.d(d[2]),
		.e(e[2]),
		.f(f[2]),
		.g(g[2]),
		.Ent(GUnid)
	);
	
	SegmentsDisplay Disp1DEZ(
		.a(a[3]),
		.b(b[3]),
		.c(c[3]),
		.d(d[3]),
		.e(e[3]),
		.f(f[3]),
		.g(g[3]),
		.Ent(GDez)
	);
	
	
	// DISPLAY GARRAFAS DUZIAS ------------------------
	
	DoubleDabble ConversorGDZ(
		.Unidades(GDZUnid),
		.Dezenas(GDZDez),
		.Binary({1'b0, DZGRRF}) // COLOCAR ENTRADA
	);
	
	SegmentsDisplay Disp2UNI(
		.a(a[4]),
		.b(b[4]),
		.c(c[4]),
		.d(d[4]),
		.e(e[4]),
		.f(f[4]),
		.g(g[4]),
		.Ent(GDZUnid)
	);
	
	SegmentsDisplay Disp2DEZ(
		.a(a[5]),
		.b(b[5]),
		.c(c[5]),
		.d(d[5]),
		.e(e[5]),
		.f(f[5]),
		.g(g[5]),
		.Ent(GDZDez)
	);
	
endmodule