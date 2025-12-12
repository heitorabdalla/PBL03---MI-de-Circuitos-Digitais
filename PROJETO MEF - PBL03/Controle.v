module Controle(S, A, B, Op);
	input [3:0] A;
	input [3:0] B;
	input Op;
	output [3:0] S;
	
	wire [3:0] T0;
	wire [3:0] T1;

	not(nOp, Op);
	
	and And0(T0[0], A[0], nOp);
	and And1(T0[1], A[1], nOp);
	and And2(T0[2], A[2], nOp);
	and And3(T0[3], A[3], nOp);
	
	and And4(T1[0], B[0], Op);
	and And5(T1[1], B[1], Op);
	and And6(T1[2], B[2], Op);
	and And7(T1[3], B[3], Op);
	
	or Or0(S[0], T0[0], T1[0]);
	or Or1(S[1], T0[1], T1[1]);
	or Or2(S[2], T0[2], T1[2]);
	or Or3(S[3], T0[3], T1[3]);

endmodule