module ContadorAteDez(S, Unid, Btn, rst);
	input Btn, rst;
	output [3:0]S;
	output [3:0]Unid;
	wire [7:0]T;
	wire D0, D1, D2, D3;
	
	wire [5:0]TDZ;
	wire DZ0, DZ1, DZ2, DZ3, DZ;

	FlipFlopD FFD0(
	.clk(DZ),
	.d(D0),
	.q(S[0]),
	.rst(rst));
	
	FlipFlopD FFD1(
	.clk(DZ),
	.d(D1),
	.q(S[1]),
	.rst(rst));
	
	FlipFlopD FFD2(
	.clk(DZ),
	.d(D2),
	.q(S[2]),
	.rst(rst));
	
	FlipFlopD FFD3(
	.clk(DZ),
	.d(D3),
	.q(S[3]),
	.rst(rst));
	
	// Logica D3
	and And0(T[0], S[3], ~S[1]);
	and And1(T[1], S[2], S[1], S[0]);
	or Or0(D3, T[1], T[0]);

	// Logica D2
	and And2(T[2], S[2], ~S[1]);
	and And3(T[3], S[2], ~S[0]);
	and And4(T[4], ~S[2], S[1], S[0]);
	or Or1(D2, T[2], T[3], T[4]);
	
	// Logica D1
	and And5(T[5], ~S[1], S[0]);
	and And6(T[6], ~S[3], S[1], ~S[0]);
	or Or2(D1, T[6], T[5]);
	
	// Logica D0
	or Or3(T[7], ~S[3], ~S[1]);
	and And7(D0, ~S[0], T[7]);
	
	
	// CONTADOR ATÉ 12!!! ----------------------
	
	FlipFlopD FFDZ0(
	.clk(Btn),
	.d(DZ0),
	.q(Unid[0]),
	.rst(rst));
	
	FlipFlopD FFDZ1(
	.clk(Btn),
	.d(DZ1),
	.q(Unid[1]),
	.rst(rst));
	
	FlipFlopD FFDZ2(
	.clk(Btn),
	.d(DZ2),
	.q(Unid[2]),
	.rst(rst));
	
	FlipFlopD FFDZ3(
	.clk(Btn),
	.d(DZ3),
	.q(Unid[3]),
	.rst(rst));
	
	assign DZ0 = ~Unid[0];
	assign DZ1 = (Unid[1] ^ Unid[0]);
	assign DZ2 = (Unid[2] & (~Unid[1] | ~Unid[0])) | (~Unid[3] & ~Unid[2] & Unid[1] & Unid[0]);
	assign DZ3 = (Unid[3] & (~Unid[1] | ~Unid[0])) | (Unid[2] & Unid[1] & Unid[0]);
	
	// Logica DZ
	and And14(DZ, Unid[3], ~Unid[2], Unid[1], Unid[0]);

endmodule