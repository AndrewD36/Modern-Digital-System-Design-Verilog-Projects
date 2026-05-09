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
    // output Cout,
    output [4:0] S
    );

    wire W3, W2, W1, W0;

    //assign S = A + B + C;

    full_adder U0(.A(A[0]), .B(B[0]^C), .C(C), .F(S[0]), .G(W0));
    full_adder U1(.A(A[1]), .B(B[1]^C), .C(W0), .F(S[1]), .G(W1));
    full_adder U2(.A(A[2]), .B(B[2]^C), .C(W1), .F(S[2]), .G(W2));
    full_adder U3(.A(A[3]), .B(B[3]^C), .C(W2), .F(S[3]), .G(W3));

    assign S[4] = W3;
endmodule

/*
module decoder_5bits(
    input Cout,
    input [4:0] sum,
    output reg [3:0] tens, ones
    );

    always @(Cout, sum)
    begin
        case(Cout)
            (Cout == 0):
            begin
                case(sum)
                    4'b0111:
                    begin
                        tens = 4'b0000;
                        ones = 4'b0111;
                    end
                endcase
            end

            (Cout == 1):
            begin
                case(sum)
                    4'b0111:
                    begin
                        tens = 4'b1011;
                        ones = 4'b1001;
                    end
                endcase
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
        .C          (C),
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
*/

module testbench;
    reg [3:0] A, B;
    reg C;
    wire [4:0] S;

    ripple_carry_adder UUT(A, B, C, S);

    initial begin
        $dumpfile("MRE2.vcd");
        $dumpvars(0, testbench);

        A = 4'b0001; B = 4'b1001; C = 1; #5
        $finish;
    end

endmodule