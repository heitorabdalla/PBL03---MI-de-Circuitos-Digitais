module SegmentsDisplay(a, b, c, d, e, f, g, Ent);
	input [3:0] Ent;
	output a, b, c, d, e, f, g;
	wire [10:0] T;
	
	// Segmento a
	and And0(T[0], ~Ent[3], ~Ent[2], ~Ent[1], Ent[0]);
	and And1(T[1], Ent[2], ~Ent[1], ~Ent[0]);
	
	or Or0(a, T[0], T[1]);
	
	// Segmento b
	
	xor Xor0(T[2], Ent[1], Ent[0]);
	and And2(b, Ent[2], T[2]);
	
	// Segmento c
	and And3(c , ~Ent[2], Ent[1], ~Ent[0]);
	
	// Segmento d
	
	xnor Xnor0(T[3], Ent[1], Ent[0]);
	and And4(T[4], Ent[2], T[3]);
	or Or1(d, T[4], T[0]);
	
	// Segmento e
	
	and And5(T[5], Ent[2], ~Ent[1]);
	or Or2(e, Ent[0], T[5]);
	
	// Segmento f
	or Or3(T[6], ~Ent[2], Ent[0]);
	and And6(T[7], T[6], Ent[1]);
	and And7(T[8], ~Ent[3], ~Ent[2], Ent[0]);
	or Or4(f, T[7], T[8]);
	
	// Segmento g

	and And8(T[9], ~Ent[3], ~Ent[2], ~Ent[1]);
	and And9(T[10], Ent[2], Ent[1], Ent[0]);
	or Or5(g, T[9], T[10]);
	
endmodule