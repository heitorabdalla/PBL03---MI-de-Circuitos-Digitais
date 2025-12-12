module Comparador(S, A);
	input [3:0]A;
	output S;
	
	or Or0(T0, A[1], A[0]);
	and And0(T1, A[2], T0);
	
	or Or1(S, A[3], T1);
	
endmodule