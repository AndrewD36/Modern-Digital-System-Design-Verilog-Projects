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

module testbench;
    reg [3:0] data;
    wire [6:0] seg7;

    Seg7Decode UUT(data, seg7);

    initial begin
        $dumpfile("Seg7DecodeTB.vcd");
        $dumpvars(0, testbench);

        data = 4'b0001; #5
        data = 4'b0010; #5
        data = 4'b0100; #5
        data = 4'b0111; #5
        data = 4'b1010; #5
        data = 4'b1011; #5
        data = 4'b1111; #5
        $finish;
    end
endmodule