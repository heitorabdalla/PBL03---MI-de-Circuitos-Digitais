module Debouncer(
	input clk,
	input btn_in,
	output btn_out
);
	
	// LOGICA:
	wire T1, T2, T3, notT3;
	Divisor50MHz DivisorHZ(.clk(clk), .saida(T1));
	
	
	FlipFlopD FF0(.clk(T1), .d(btn_in), .q(T2));
	FlipFlopD FF1(.clk(T1), .d(T2), .q(T3));
	
	not NT3(notT3, T3);
	and Saida(btn_out, notT3, T2);
endmodule