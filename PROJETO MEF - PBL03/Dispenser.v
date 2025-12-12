module Dispenser(Qtdd, Clk, Decresce, rst, DAPUM);
	input Clk, Decresce, rst, DAPUM;
	output [6:0]Qtdd;
	
	wire Cont, pulso, MenosQuinze, diminuir;
	wire A, B, C, D, D3, D2, D1, D0;
	
	assign Cont = (Decresce | pulso) & Clk;
	assign MenosQuinze = pulso & Clk;
	
	assign diminuir = MenosQuinze | DAPUM;
	
	assign pulso = ~A | ~B | ~C | ~D;
	
	assign D3 = (A & (~B | ~C | ~D)) | (~A & B & C & D);
	assign D2 =  (B & (~C | ~D)) | (~B & C & D);
	assign D1 = C ^ D;
	assign D0 = ~D;
	
	
	FlipFlopD FF0(
	.clk(Cont),
	.d(D0),
	.q(D),
	.rst(rst));// VERIFICAR A ORDEM ABCD, ACABEI DE INVERTER! TÁ DCBA SEGUINDO D0, D1...
	
	FlipFlopD FF1(
	.clk(Cont),
	.d(D1),
	.q(C),
	.rst(rst));
	
	FlipFlopD FF2(
	.clk(Cont),
	.d(D2),
	.q(B),
	.rst(rst));
	
	FlipFlopD FF3(
	.clk(Cont),
	.d(D3),
	.q(A),
	.rst(rst));
	
	ContadorDecrescente ArmazemDeRolhas(
		.botao(diminuir),
		.somaUm(1'b0),
		.clk(Clk),
		.PL(rst),
		.P(7'd60),
		.S(Qtdd));

endmodule