module Divisor50MHz(
	input clk,
	output saida
);
	
	wire [23:0]W;  // CORREÇÃO 1: 24 bits (0 a 23) ao invés de 23 bits
	
	FlipFlopD F0(.clk(clk), .d(~W[0]), .q(W[0]));
	FlipFlopD F1(.clk(W[0]), .d(~W[1]), .q(W[1]));
	FlipFlopD F2(.clk(W[1]), .d(~W[2]), .q(W[2]));
	FlipFlopD F3(.clk(W[2]), .d(~W[3]), .q(W[3]));
	FlipFlopD F4(.clk(W[3]), .d(~W[4]), .q(W[4]));
	FlipFlopD F5(.clk(W[4]), .d(~W[5]), .q(W[5]));
	FlipFlopD F6(.clk(W[5]), .d(~W[6]), .q(W[6]));
	FlipFlopD F7(.clk(W[6]), .d(~W[7]), .q(W[7]));
	FlipFlopD F8(.clk(W[7]), .d(~W[8]), .q(W[8]));
	FlipFlopD F9(.clk(W[8]), .d(~W[9]), .q(W[9]));
	FlipFlopD F10(.clk(W[9]), .d(~W[10]), .q(W[10]));
	FlipFlopD F11(.clk(W[10]), .d(~W[11]), .q(W[11]));
	FlipFlopD F12(.clk(W[11]), .d(~W[12]), .q(W[12]));
	FlipFlopD F13(.clk(W[12]), .d(~W[13]), .q(W[13]));
	FlipFlopD F14(.clk(W[13]), .d(~W[14]), .q(W[14]));
	FlipFlopD F15(.clk(W[14]), .d(~W[15]), .q(W[15]));
	FlipFlopD F16(.clk(W[15]), .d(~W[16]), .q(W[16]));
	FlipFlopD F17(.clk(W[16]), .d(~W[17]), .q(W[17]));
	FlipFlopD F18(.clk(W[17]), .d(~W[18]), .q(W[18]));
	FlipFlopD F19(.clk(W[18]), .d(~W[19]), .q(W[19]));
	FlipFlopD F20(.clk(W[19]), .d(~W[20]), .q(W[20]));
	FlipFlopD F21(.clk(W[20]), .d(~W[21]), .q(W[21]));
	FlipFlopD F22(.clk(W[21]), .d(~W[22]), .q(W[22]));
	FlipFlopD F23(.clk(W[22]), .d(~W[23]), .q(W[23]));  
	
	assign saida = W[22];
	
endmodule