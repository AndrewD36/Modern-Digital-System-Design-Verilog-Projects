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

module testbench;
    reg Eq;
    reg [3:0] digit, data;
    wire [3:0] D;

    equals_switch UUT(Eq, digit, data, D);

    initial begin
        $dumpfile("equals_switchTB.vcd");
        $dumpvars(0, testbench);

        Eq = 0; digit = 4'b1111; data = 0000; #5
        Eq = 1; digit = 4'b1111; data = 0000; #5
        $finish;
    end
endmodule