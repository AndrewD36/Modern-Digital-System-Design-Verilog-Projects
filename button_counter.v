module button_counter(
    input button, rst,
    output reg [3:0] count = 0
    );

    always@(posedge button, posedge rst) begin
        count = count + 1; // counter
        if (rst == 1)
            count = 0;
        if (count == 10)
            count = 0;
    end
endmodule