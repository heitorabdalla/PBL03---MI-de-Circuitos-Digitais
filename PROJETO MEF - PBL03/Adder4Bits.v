module Adder4Bits(S, Cout, A, B, Cin);
	input Cin;
	input [3:0] A;
	input [3:0] B;
	output [3:0] S;
	output Cout;
	
	wire T0, T1, T2;
	
	Adder A0(
		.S(S[0]),
		.Cout(T0),
		.A(A[0]),
		.B(B[0]),
		.Cin(Cin));
		
	Adder A1(
		.S(S[1]),
		.Cout(T1),
		.A(A[1]),
		.B(B[1]),
		.Cin(T0));

	Adder A2(
		.S(S[2]),
		.Cout(T2),
		.A(A[2]),
		.B(B[2]),
		.Cin(T1));
		
	Adder A3(
		.S(S[3]),
		.Cout(Cout),
		.A(A[3]),
		.B(B[3]),
		.Cin(T2));
		
endmodule