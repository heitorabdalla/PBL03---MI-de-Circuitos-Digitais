module CQ(finalizado, descarte, pulso, aprovar, desaprovado, Clk, rst);
	input pulso, aprovar, desaprovado, Clk, rst;
	output descarte, finalizado;
	
	wire FFD0, J0, K0, Q0, QB0, J1, Q1, A;
	
	assign FFD0 = (pulso | A) & (~finalizado & ~descarte);
	
	FlipFlopD FF0(
	.clk(Clk),
	.d(FFD0),
	.q(A),
	.rst(rst));
	
	assign finalizado = (A & aprovar & Q1);
	assign descarte = (A & desaprovado & Q1 & QB0);
	
	assign J0 = (A & (~desaprovado | aprovar));
	assign K0 = (A & (Q0 | (desaprovado & ~aprovar)));
	
	assign J1 = (A & (desaprovado ^ aprovar));
	
	
	FlipFlopJK FF1(
    .CLK(Clk),
    .J(J0),
    .K(K0),
    .PRE(1'b0),
    .CLR(rst),
    .Q(Q0),
    .Q_BAR(QB0));
	 
	 FlipFlopJK FF2(
    .CLK(Clk),
    .J(J1),
    .K(A),
    .PRE(1'b0),
    .CLR(rst),
    .Q(Q1),
    .Q_BAR());

endmodule