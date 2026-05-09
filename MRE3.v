module full_adder(
	input A, B, C,
	output F, G
    );

	assign F = A^B^C; // boolean algebra for sum
	assign G = (A&B)|(B&C)|(A&C); // boolean algebra for carry
endmodule

module ripple_carry_adder(
    input [3:0] A, B,
    input C,
    output [4:0] S
    );

    wire W2, W1, W0;

    assign S = A + B + C;

    full_adder U0(.A(A[0]), .B(B[0]^C), .C(C), .F(S[0]), .G(W0));
    full_adder U1(.A(A[1]), .B(B[1]^C), .C(W0), .F(S[1]), .G(W1));
    full_adder U2(.A(A[2]), .B(B[2]^C), .C(W1), .F(S[2]), .G(W2));
    full_adder U3(.A(A[3]), .B(B[3]^C), .C(W2), .F(S[3]), .G(S[4]));
endmodule

module testbench;
    reg [3:0] A, B;
    reg C;
    wire [4:0] S;

    ripple_carry_adder UUT(A, B, C, S);

    initial begin
        $dumpfile("MRE3.vcd");
        $dumpvars(0, testbench);

        A = 4'b0001; B = 4'b1001; C = 1; #5
        $finish;
    end
endmodule