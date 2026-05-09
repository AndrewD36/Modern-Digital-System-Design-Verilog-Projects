module full_adder(
	input A, B, C,
	output F, G
    );

	assign F = A^B^C; // boolean algebra for sum
	assign G = (A&B)|(B&C)|(A&C); // boolean algebra for carry
endmodule

module ripple_carry_adder(
	input [3:0] A, B,
	input Cin,
    output Cout,
	output [4:0] S
    );

    wire C1, C2, C3;

    // assign S = A + B + Cout;

	full_adder U0(A[0], B[0]^Cin, Cin, S[0], C1);
    full_adder U1(A[1], B[1]^Cin, C1, S[1], C2);
	full_adder U2(A[2], B[2]^Cin, C2, S[2], C3);
    full_adder U3(A[3], B[3]^Cin, C3, S[3], Cout);
endmodule

module decoder_5bits(
    input Cout,
    input [4:0] sum,
    output reg [3:0] tens, ones
    );

    always @(Cout, sum)
    begin
        if (Cout == 0)
            case(sum)
                4'b0111:
                begin
                    tens = 4'b0000;
                    ones = 4'b0111;
                end
            endcase
        
        if (Cout == 1)
            case(sum)
                4'b0111:
                begin
                    tens = 4'b1011;
                    ones = 4'b1001;
                end
            endcase
    end
endmodule

module top(
    input [3:0] A, B,
    input C,
    output [3:0] tens, ones
    );

    wire COUT;
    wire [4:0] SUM;

    ripple_carry_adder U1(
        .A          (A),
        .B          (B),
        .Cin        (C),
        .Cout       (COUT),
        .S          (SUM)
    );

    decoder_5bits U2(
        .Cout       (COUT),
        .sum        (SUM),
        .tens       (tens),
        .ones       (ones)
    );
endmodule

module testbench;
    reg [3:0] A, B;
    reg C;
    wire [3:0] tens, ones;

    top UUT(A, B, C, tens, ones);

    initial begin
        $dumpfile("MRE.vcd");
        $dumpvars(0, testbench);

        A = 4'b0000; B = 4'b1001; C = 1; #10
        $finish;
    end
endmodule