module Enchimento(Enchendo, Finalizado, rst, GExists, Sensor, Clk);
	input rst;
	input GExists;
	input Clk;
	input Sensor;

	output Enchendo;
	output Finalizado;
	
	wire J0, K0, J1, Q0,QB1;
	
	assign J0 = GExists & ~FFCHEIO;
	assign K0 = ~GExists | FFCHEIO;
	
	assign J1 = GExists & FFCHEIO & Q0;
	//assign Finalizado = GExists & FFCHEIO & QB1;
	
	assign Enchendo = GExists & ~FFCHEIO & QB1 & Q0;
	
	FlipFlopJK Cheio(
    .CLK(Clk),
    .J(Sensor & GExists),
    .K(~GExists),
    .PRE(1'b0),
    .CLR(rst),
    .Q(FFCHEIO),
    .Q_BAR());
	
	FlipFlopJK FF0(
    .CLK(Clk),
    .J(J0),
    .K(K0),
    .PRE(1'b0),
    .CLR(rst),
    .Q(Q0),
    .Q_BAR());
	 
	 FlipFlopJK FF1(
    .CLK(Clk),
    .J(J1),
    .K(1'b1),
    .PRE(1'b0),
    .CLR(rst),
    .Q(Finalizado),
    .Q_BAR(QB1));

endmodule