module DoubleDabble(Unidades, Dezenas, Binary);
	input [7:0] Binary;
	output [3:0] Unidades;
	output [3:0] Dezenas;
	
	wire [3:0] TempUNI0;
	wire [3:0] TempUNI1; 
	wire [3:0] TempUNI2;
	wire [3:0] TempUNI3; 
	wire [3:0] TempUNI4;
	wire [3:0] TempUNI5;
	wire [3:0] TempUNI6;
	wire [3:0] TempUNI7;
	wire [3:0] TempDEZ0;
	wire [3:0] TempDEZ1;
	wire [3:0] TempDEZ2;
	wire [3:0] TempDEZ3;
	wire [3:0] TempDEZ4;
	wire [3:0] TempDEZ5;
	wire [3:0] TempDEZ6;
	wire [3:0] TempDEZ7;
	wire [7:0] C;
	wire [7:0] CD;
	wire [6:0]Comp;
	wire [6:0]CompD;
	wire [4:0]SM0;
	wire [4:0]SM1;
	wire [4:0]SM2;
	wire [4:0]SM3;
	wire [4:0]SM4;
	wire [4:0]SM5;
	wire [4:0]SM6;
	wire [4:0]SM7;
	wire [4:0]SMD0;
	wire [4:0]SMD1;
	wire [4:0]SMD2;
	wire [4:0]SMD3;
	wire [4:0]SMD4;
	wire [4:0]SMD5;
	wire [4:0]SMD6;
	wire [4:0]SMD7;
	
	assign TempUNI0 = 4'b0000;
	assign TempDEZ0 = 4'b0000;

	// block 0 UNID
	Adder4Bits AUNI0(
		.S(SM0),
		.Cout(C[0]),
		.A({TempUNI0[2], TempUNI0[1], TempUNI0[0], Binary[7]}),
		.B(4'b0011),
		.Cin(1'b0));
	
	Comparador UNI0(
	.S(Comp[0]),
	.A({TempUNI0[2], TempUNI0[1], TempUNI0[0], Binary[7]}));
	
	Controle CTRLUNI0(
	.S(TempUNI1),
	.A({TempUNI0[2], TempUNI0[1], TempUNI0[0], Binary[7]}),
	.B(SM0),
	.Op(Comp[0]));
	
	// block 1 UNID
	Adder4Bits AUNI1(
		.S(SM1),
		.Cout(C[1]),
		.A({TempUNI1[2], TempUNI1[1], TempUNI1[0], Binary[6]}),
		.B(4'b0011),
		.Cin(1'b0));
	
	Comparador UNI1(
	.S(Comp[1]),
	.A({TempUNI1[2], TempUNI1[1], TempUNI1[0], Binary[6]}));
	
	Controle CTRLUNI1(
	.S(TempUNI2),
	.A({TempUNI1[2], TempUNI1[1], TempUNI1[0], Binary[6]}),
	.B(SM1),
	.Op(Comp[1]));
	
	// block 2 UNID
	Adder4Bits AUNI2(
		.S(SM2),
		.Cout(C[2]),
		.A({TempUNI2[2], TempUNI2[1], TempUNI2[0], Binary[5]}),
		.B(4'b0011),
		.Cin(1'b0));
	
	Comparador UNI2(
	.S(Comp[2]),
	.A({TempUNI2[2], TempUNI2[1], TempUNI2[0], Binary[5]}));
	
	Controle CTRLUNI2(
	.S(TempUNI3),
	.A({TempUNI2[2], TempUNI2[1], TempUNI2[0], Binary[5]}),
	.B(SM2),
	.Op(Comp[2]));

	// block 3 UNID
	Adder4Bits AUNI3(
		.S(SM3),
		.Cout(C[3]),
		.A({TempUNI3[2], TempUNI3[1], TempUNI3[0], Binary[4]}),
		.B(4'b0011),
		.Cin(1'b0));
	
	Comparador UNI3(
	.S(Comp[3]),
	.A({TempUNI3[2], TempUNI3[1], TempUNI3[0], Binary[4]}));
	
	Controle CTRLUNI3(
	.S(TempUNI4),
	.A({TempUNI3[2], TempUNI3[1], TempUNI3[0], Binary[4]}),
	.B(SM3),
	.Op(Comp[3]));
	
	// block 4 UNID
	Adder4Bits AUNI4(
		.S(SM4),
		.Cout(C[4]),
		.A({TempUNI4[2], TempUNI4[1], TempUNI4[0], Binary[3]}),
		.B(4'b0011),
		.Cin(1'b0));
	
	Comparador UNI4(
	.S(Comp[4]),
	.A({TempUNI4[2], TempUNI4[1], TempUNI4[0], Binary[3]}));
	
	Controle CTRLUNI4(
	.S(TempUNI5),
	.A({TempUNI4[2], TempUNI4[1], TempUNI4[0], Binary[3]}),
	.B(SM4),
	.Op(Comp[4]));
	
	// block 5 UNID
	Adder4Bits AUNI5(
		.S(SM5),
		.Cout(C[5]),
		.A({TempUNI5[2], TempUNI5[1], TempUNI5[0], Binary[2]}),
		.B(4'b0011),
		.Cin(1'b0));
	
	Comparador UNI5(
	.S(Comp[5]),
	.A({TempUNI5[2], TempUNI5[1], TempUNI5[0], Binary[2]}));
	
	Controle CTRLUNI5(
	.S(TempUNI6),
	.A({TempUNI5[2], TempUNI5[1], TempUNI5[0], Binary[2]}),
	.B(SM5),
	.Op(Comp[5]));
	
	// block 6 UNID
	Adder4Bits AUNI6(
		.S(SM6),
		.Cout(C[6]),
		.A({TempUNI6[2], TempUNI6[1], TempUNI6[0], Binary[1]}),
		.B(4'b0011),
		.Cin(1'b0));
	
	Comparador UNI6(
	.S(Comp[6]),
	.A({TempUNI6[2], TempUNI6[1], TempUNI6[0], Binary[1]}));
	
	Controle CTRLUNI6(
	.S(TempUNI7),
	.A({TempUNI6[2], TempUNI6[1], TempUNI6[0], Binary[1]}),
	.B(SM6),
	.Op(Comp[6]));

	// block 7 UNID
	Adder4Bits AUNI7(
		.S(SM7),
		.Cout(C[7]),
		.A({TempUNI7[2], TempUNI7[1], TempUNI7[0], Binary[0]}),
		.B(4'b0011),
		.Cin(1'b0));
	
	Controle CTRLUNI7(
	.S(Unidades),
	.A({TempUNI7[2], TempUNI7[1], TempUNI7[0], Binary[0]}),
	.B(SM7),
	.Op(0));

	// ----------------------------------------------------- DEZENAS ------------------------------
	
	// block 0 DEZ
	Adder4Bits ADEZ0(
		.S(SMD0),
		.Cout(CD[0]),
		.A({TempDEZ0[2], TempDEZ0[1], TempDEZ0[0], TempUNI0[3]}),
		.B(4'b0011),
		.Cin(1'b0));
	
	Comparador DEZ0(
	.S(CompD[0]),
	.A({TempDEZ0[2], TempDEZ0[1], TempDEZ0[0], TempUNI0[3]}));
	
	Controle CTRLDEZ0(
	.S(TempDEZ1),
	.A({TempDEZ0[2], TempDEZ0[1], TempDEZ0[0], TempUNI0[3]}),
	.B(SMD0),
	.Op(CompD[0]));
	
	// block 1 DEZ
	Adder4Bits ADEZ1(
		.S(SMD1),
		.Cout(CD[1]),
		.A({TempDEZ1[2], TempDEZ1[1], TempDEZ1[0], TempUNI1[3]}),
		.B(4'b0011),
		.Cin(1'b0));
	
	Comparador DEZ1(
	.S(CompD[1]),
	.A({TempDEZ1[2], TempDEZ1[1], TempDEZ1[0], TempUNI1[3]}));
	
	Controle CTRLDEZ1(
	.S(TempDEZ2),
	.A({TempDEZ1[2], TempDEZ1[1], TempDEZ1[0], TempUNI1[3]}),
	.B(SMD1),
	.Op(CompD[1]));

	// block 2 DEZ
	Adder4Bits ADEZ2(
		.S(SMD2),
		.Cout(CD[2]),
		.A({TempDEZ2[2], TempDEZ2[1], TempDEZ2[0], TempUNI2[3]}),
		.B(4'b0011),
		.Cin(1'b0));
	
	Comparador DEZ2(
	.S(CompD[2]),
	.A({TempDEZ2[2], TempDEZ2[1], TempDEZ2[0], TempUNI2[3]}));
	
	Controle CTRLDEZ2(
	.S(TempDEZ3),
	.A({TempDEZ2[2], TempDEZ2[1], TempDEZ2[0], TempUNI2[3]}),
	.B(SMD2),
	.Op(CompD[2]));
	
	// block 3 DEZ
	Adder4Bits ADEZ3(
		.S(SMD3),
		.Cout(CD[3]),
		.A({TempDEZ3[2], TempDEZ3[1], TempDEZ3[0], TempUNI3[3]}),
		.B(4'b0011),
		.Cin(1'b0));
	
	Comparador DEZ3(
	.S(CompD[3]),
	.A({TempDEZ3[2], TempDEZ3[1], TempDEZ3[0], TempUNI3[3]}));
	
	Controle CTRLDEZ3(
	.S(TempDEZ4),
	.A({TempDEZ3[2], TempDEZ3[1], TempDEZ3[0], TempUNI3[3]}),
	.B(SMD3),
	.Op(CompD[3]));	
	
	// block 4 DEZ
	Adder4Bits ADEZ4(
		.S(SMD4),
		.Cout(CD[4]),
		.A({TempDEZ4[2], TempDEZ4[1], TempDEZ4[0], TempUNI4[3]}),
		.B(4'b0011),
		.Cin(1'b0));
	
	Comparador DEZ4(
	.S(CompD[4]),
	.A({TempDEZ4[2], TempDEZ4[1], TempDEZ4[0], TempUNI4[3]}));
	
	Controle CTRLDEZ4(
	.S(TempDEZ5),
	.A({TempDEZ4[2], TempDEZ4[1], TempDEZ4[0], TempUNI4[3]}),
	.B(SMD4),
	.Op(CompD[4]));	
	
	// block 5 DEZ
	Adder4Bits ADEZ5(
		.S(SMD5),
		.Cout(CD[5]),
		.A({TempDEZ5[2], TempDEZ5[1], TempDEZ5[0], TempUNI5[3]}),
		.B(4'b0011),
		.Cin(1'b0));
	
	Comparador DEZ5(
	.S(CompD[5]),
	.A({TempDEZ5[2], TempDEZ5[1], TempDEZ5[0], TempUNI5[3]}));
	
	Controle CTRLDEZ5(
	.S(TempDEZ6),
	.A({TempDEZ5[2], TempDEZ5[1], TempDEZ5[0], TempUNI5[3]}),
	.B(SMD5),
	.Op(CompD[5]));

	// block 6 DEZ
	Adder4Bits ADEZ6(
		.S(SMD6),
		.Cout(CD[6]),
		.A({TempDEZ6[2], TempDEZ6[1], TempDEZ6[0], TempUNI6[3]}),
		.B(4'b0011),
		.Cin(1'b0));
	
	Comparador DEZ6(
	.S(CompD[6]),
	.A({TempDEZ6[2], TempDEZ6[1], TempDEZ6[0], TempUNI6[3]}));
	
	Controle CTRLDEZ6(
	.S(TempDEZ7),
	.A({TempDEZ6[2], TempDEZ6[1], TempDEZ6[0], TempUNI6[3]}),
	.B(SMD6),
	.Op(CompD[6]));
	
	// block 7 DEZ
	Adder4Bits ADEZ7(
		.S(SMD7),
		.Cout(CD[7]),
		.A({TempDEZ7[2], TempDEZ7[1], TempDEZ7[0], TempUNI7[3]}),
		.B(4'b0011),
		.Cin(1'b0));
	
	Controle CTRLDEZ7(
	.S(Dezenas),
	.A({TempDEZ7[2], TempDEZ7[1], TempDEZ7[0], TempUNI7[3]}),
	.B(SMD7),
	.Op(0));
	
endmodule