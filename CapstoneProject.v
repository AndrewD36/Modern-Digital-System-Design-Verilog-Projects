module button_counter(
    input button, rst,
    output reg [3:0] count = 0
    );

    always@(posedge button, posedge rst) 
    begin
        count = count + 1; // counter
        if (rst == 1)
            count = 0;
        if (count == 10)
            count = 0;
    end
endmodule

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

    wire W3, W2, W1, W0;

  

    full_adder U0(.A(A[0]), .B(B[0]^C), .C(C), .F(S[0]), .G(W0));
    full_adder U1(.A(A[1]), .B(B[1]^C), .C(W0), .F(S[1]), .G(W1));
    full_adder U2(.A(A[2]), .B(B[2]^C), .C(W1), .F(S[2]), .G(W2));
    full_adder U3(.A(A[3]), .B(B[3]^C), .C(W2), .F(S[3]), .G(W3));
    full_adder U4(.A(1'b0), .B(1'b0 ^ C), .C(W3), .F(S[4]), .G());

endmodule

module decoder_5bits(
    input [4:0] sum,
    output reg [3:0] tens, ones
    );

    always @(sum)
    begin
        case(sum)
            5'b10111: // -9
            begin
                tens = 4'b1011;
                ones = 4'b1001;
            end

            5'b11000: // -8
            begin
                tens = 4'b1011;
                ones = 4'b1000;
            end

            5'b11001: // -7
            begin
                tens = 4'b1011;
                ones = 4'b0111;
            end

            5'b11010: // -6
            begin
                tens = 4'b1011;
                ones = 4'b0110;
            end

            5'b11011: // -5
            begin
                tens = 4'b1011;
                ones = 4'b0101;
            end

            5'b11100: // -4
            begin
                tens = 4'b1011;
                ones = 4'b0100;
            end

            5'b11101: // -3
            begin
                tens = 4'b1011;
                ones = 4'b0011;
            end

            5'b11110: // -2
            begin
                tens = 4'b1011;
                ones = 4'b0010;
            end

            5'b11111: // -1
            begin
                tens = 4'b1011;
                ones = 4'b0001;
            end

            5'b00000: // 0
            begin
                tens = 4'b0000;
                ones = 4'b0000;
            end

            5'b00001: // 1
            begin
                tens = 4'b0000;
                ones = 4'b0001;
            end

            5'b00010: // 2
            begin
                tens = 4'b0000;
                ones = 4'b0010;
            end

            5'b00011: // 3
            begin
                tens = 4'b0000;
                ones = 4'b0011;
            end

            5'b00100: // 4
            begin
                tens = 4'b0000;
                ones = 4'b0100;
            end

            5'b00101: // 5
            begin
                tens = 4'b0000;
                ones = 4'b0101;
            end

            5'b00110: // 6
            begin
                tens = 4'b0000;
                ones = 4'b0110;
            end

            5'b00111: // 7
            begin
                tens = 4'b0000;
                ones = 4'b0111;
            end

            5'b01000: // 8
            begin
                tens = 4'b0000;
                ones = 4'b1000;
            end

            5'b01001: // 9
            begin
                tens = 4'b0000;
                ones = 4'b1001;
            end

            5'b01010: // 10
            begin
                tens = 4'b1010;
                ones = 4'b0000;
            end

            5'b01011: // 11
            begin
                tens = 4'b1010;
                ones = 4'b0001;
            end

            5'b01100: // 12
            begin
                tens = 4'b1010;
                ones = 4'b0010;
            end
            
            5'b01101: // 13
            begin
                tens = 4'b1010;
                ones = 4'b0011;
            end

            5'b01110: // 14
            begin
                tens = 4'b1010;
                ones = 4'b0100;
            end

            5'b01111: // 15
            begin
                tens = 4'b1010;
                ones = 4'b0101;
            end

            5'b10000: // 16
            begin
                tens = 4'b1010;
                ones = 4'b0110;
            end

            5'b10001: // 17
            begin
                tens = 4'b1010;
                ones = 4'b0111;
            end

            5'b10010: // 18
            begin
                tens = 4'b1010;
                ones = 4'b1000;
            end

            default:
            begin
                tens = 4'b1111;
                ones = 4'b1111;
            end
        endcase
    end
endmodule

module equals_switch(
    input Eq,
    input [3:0] digit, data,
    output reg [3:0] D
    );

    always @(Eq, digit, data)
    begin
        if (Eq == 0)
            D = data;
        else if (Eq == 1)
            D = digit;
    end
endmodule

module Seg7Decode(       // convert active-high 4-bit hex to 7-segment display code, active low
    input [3:0] data,      // dataary input
    output reg [6:0] seg7 = 7'b1111111 // LED cathode outputs,active low, assumes common anode LEDs. Not actually registers. 
    );

    always @(data) begin
        case(data)
        //  bit order is segments ABCDEFG
          0: seg7 = 7'b0000001;  
          1: seg7 = 7'b1001111; 
          2: seg7 = 7'b0010010; 
          3: seg7 = 7'b0000110; 
          4: seg7 = 7'b1001100; 
          5: seg7 = 7'b0100100; 
          6: seg7 = 7'b0100000; 
          7: seg7 = 7'b0001111; 
          8: seg7 = 7'b0000000; 
          9: seg7 = 7'b0000100; 
          10: seg7 = 7'b1001111; // blank
          11: seg7 = 7'b1111110; // minus sign
          //12 - 15 are don't cares, reserved (blank)  
          default: seg7 = 7'b1111111; // "n" ("n" for none, but this will never happen)
       endcase
    end
endmodule

module twobitcounter( 
    input clk,
    output [1:0] count = 0
    );

    always@(posedge clk) begin
        count = count + 1;
    end
endmodule

module MUX(
    input [6:0] data1, data2, data3, data4,
    input [1:0] control,
    output reg [6:0] sseg
    );

    always@(data1, data2, data3, data4, control) begin
        case(control)
            0: sseg = data1;
            1: sseg = data2;
            2: sseg = data3;
            3: sseg = data4;
        endcase
    end
endmodule

module CathodeDecoder(
    input [1:0] control,
    output reg [3:0] out
    );

    always@(control)begin
        case(control)
            0: out = 4'b0001; //line decoder!
            1: out = 4'b0010;
            2: out = 4'b0100;
            3: out = 4'b1000;
        endcase
    end
endmodule

module SSEG_4x7(
    input clk,
    input [3:0] data1, data2, data3, data4,
    output [6:0] sseg,
    output [3:0] cathodes
    );

    wire [6:0] D1, D2, D3, D4;
    wire [1:0] COUNT;

    Seg7Decode SSEG1(
        .data   (data1),
        .seg7   (D1)
        );

    Seg7Decode SSEG2(
        .data   (data2),
        .seg7   (D2)
        );

    Seg7Decode SSEG3(
        .data   (data3),
        .seg7   (D3)
        );

    Seg7Decode SSEG4(
        .data   (data4),
        .seg7   (D4)
        );

    twobitcounter SSEG_2BC(
        .clk        (clk),
        .count      (COUNT)
        );

    CathodeDecoder SSEG_CD(
        .control    (COUNT),
        .out        (cathodes)
        );

    MUX SSEG_MUX(
        .data1      (D1),
        .data2      (D2),
        .data3      (D3),
        .data4      (D4),
        .control    (COUNT),
        .sseg       (sseg)
        );
endmodule

module ArithmeticCalculator(
    input A, B, Op, Eq, rst, clk,
    output [3:0] cathodes,
    output [6:0] sseg
    );

    wire [4:0] SUM;
    wire [3:0] DATA1, DATA2, TENS, ONES, D3, D4;

    button_counter BTN_A(
        .button     (A),
        .rst        (rst),
        .count      (DATA1)
        );

    button_counter BTN_B(
        .button     (B),
        .rst        (rst),
        .count      (DATA2)
        );

    ripple_carry_adder RCA(
        .A          (DATA1),
        .B          (DATA2),
        .C          (Op),
        .S          (SUM)
        );

    decoder_5bits DCDR_5B(
        .sum        (SUM),
        .tens       (TENS),
        .ones       (ONES)
        );

    equals_switch EQS_tens(
        .Eq         (Eq),
        .digit      (TENS),
        .data       (DATA1),
        .D          (D3)
        );

    equals_switch EQS_ones(
        .Eq         (Eq),
        .digit      (ONES),
        .data       (DATA2),
        .D          (D4)
        );

    SSEG_4x7 SSEG(
        .clk        (clk),
        .data1      (),
        .data2      (),
        .data3      (D3),
        .data4      (D4),
        .sseg       (sseg),
        .cathodes   (cathodes)
        );
endmodule

module ArithmeticCalculator_TB;
    reg A, B, Op, Eq, rst, clk;
    wire [3:0] cathodes;
    wire [6:0] sseg;

    ArithmeticCalculator UUT(A, B, Op, Eq, rst, clk, cathodes, sseg);

    always
    begin
        clk = 1'b0;
        clk = ~clk; #2;
    end

    initial begin
        $dumpfile("ArithmaticCalculator.vcd");
        $dumpvars(0, ArithmeticCalculator_TB);

        //4 + 3 = 7
        A=1; B=1; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=0; Eq=0; rst=0; #2
        A=1; B=1; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=0; Eq=0; rst=0; #2
        A=1; B=1; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=0; Eq=0; rst=0; #2
        A=1; B=0; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=0; Eq=1; rst=0; #2
        A=0; B=0; Op=0; Eq=1; rst=0; #2
        A=0; B=0; Op=0; Eq=1; rst=0; #2
        A=0; B=0; Op=0; Eq=1; rst=0; #2
        rst=1; #8

        //4 - 3 = 1
        A=1; B=1; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=0; Eq=0; rst=0; #2
        A=1; B=1; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=0; Eq=0; rst=0; #2
        A=1; B=1; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=0; Eq=0; rst=0; #2
        A=1; B=0; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=1; Eq=0; rst=0; #2
        A=0; B=0; Op=1; Eq=0; rst=0; #2
        A=0; B=0; Op=1; Eq=0; rst=0; #2
        A=0; B=0; Op=1; Eq=0; rst=0; #2
        A=0; B=0; Op=1; Eq=1; rst=0; #2
        A=0; B=0; Op=1; Eq=1; rst=0; #2
        A=0; B=0; Op=1; Eq=1; rst=0; #2
        A=0; B=0; Op=1; Eq=1; rst=0; #2
        A=0; B=0; Op=0; Eq=0; rst=1; #8
        
        //9 + 9 = 18
        A=1; B=1; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=0; Eq=0; rst=0; #2
        A=1; B=1; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=0; Eq=0; rst=0; #2
        A=1; B=1; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=0; Eq=0; rst=0; #2
        A=1; B=1; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=0; Eq=0; rst=0; #2
        A=1; B=1; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=0; Eq=0; rst=0; #2
        A=1; B=1; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=0; Eq=0; rst=0; #2
        A=1; B=1; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=0; Eq=0; rst=0; #2
        A=1; B=1; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=0; Eq=0; rst=0; #2
        A=1; B=1; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=0; Eq=1; rst=0; #2
        A=0; B=0; Op=0; Eq=1; rst=0; #2
        A=0; B=0; Op=0; Eq=1; rst=0; #2
        A=0; B=0; Op=0; Eq=1; rst=0; #2
        A=0; B=0; Op=0; Eq=0; rst=1; #8

        //0 - 9 = -9
        A=0; B=1; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=0; Eq=0; rst=0; #2
        A=0; B=1; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=0; Eq=0; rst=0; #2
        A=0; B=1; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=0; Eq=0; rst=0; #2
        A=0; B=1; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=0; Eq=0; rst=0; #2
        A=0; B=1; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=0; Eq=0; rst=0; #2
        A=0; B=1; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=0; Eq=0; rst=0; #2
        A=0; B=1; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=0; Eq=0; rst=0; #2
        A=0; B=1; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=0; Eq=0; rst=0; #2
        A=0; B=1; Op=0; Eq=0; rst=0; #2
        A=0; B=0; Op=1; Eq=0; rst=0; #2
        A=0; B=0; Op=1; Eq=0; rst=0; #2
        A=0; B=0; Op=1; Eq=0; rst=0; #2
        A=0; B=0; Op=1; Eq=1; rst=0; #2
        A=0; B=0; Op=1; Eq=1; rst=0; #2
        A=0; B=0; Op=1; Eq=1; rst=0; #2
        A=0; B=0; Op=1; Eq=1; rst=0; #2
        A=0; B=0; Op=0; Eq=0; rst=1; #8
        $finish;
    end
endmodule