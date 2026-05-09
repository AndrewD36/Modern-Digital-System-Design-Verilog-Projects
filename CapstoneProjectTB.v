`include "CapstoneProject.v"

module ArithmeticCalculator_TB;
    reg A, B, Op, Eq, rst, clk;
    wire [3:0] cathodes;
    wire [6:0] sseg;

    ArithmeticCalculator UUT(A, B, Op, Eq, rst, clk, cathodes, sseg);

    initial begin
        $dumpfile("ArithmaticCalculator.vcd");
        $dumpvars(0, ArithmeticCalculator_TB);

        //8 + 7 = 15
        A = 1; B = 1; Op = 0; Eq = 0; rst = 0; #2
        A = 0; B = 0; Op = 0; Eq = 0; rst = 0; #2
        A = 1; B = 1; Op = 0; Eq = 0; rst = 0; #2
        A = 0; B = 0; Op = 0; Eq = 0; rst = 0; #2
        A = 1; B = 1; Op = 0; Eq = 0; rst = 0; #2
        A = 0; B = 0; Op = 0; Eq = 0; rst = 0; #2
        A = 1; B = 1; Op = 0; Eq = 0; rst = 0; #2
        A = 0; B = 0; Op = 0; Eq = 0; rst = 0; #2
        A = 1; B = 1; Op = 0; Eq = 0; rst = 0; #2
        A = 0; B = 0; Op = 0; Eq = 0; rst = 0; #2
        A = 1; B = 1; Op = 0; Eq = 0; rst = 0; #2
        A = 0; B = 0; Op = 0; Eq = 0; rst = 0; #2
        A = 1; B = 1; Op = 0; Eq = 0; rst = 0; #2
        A = 0; B = 0; Op = 0; Eq = 0; rst = 0; #2
        A = 1; B = 0; Op = 0; Eq = 0; rst = 0; #2
        A = 0; B = 0; Op = 0; Eq = 1; rst = 0; #2
        A = 0; B = 0; Op = 0; Eq = 1; rst = 0; #2
        A = 0; B = 0; Op = 0; Eq = 1; rst = 0; #2
        $finish;
    end
endmodule