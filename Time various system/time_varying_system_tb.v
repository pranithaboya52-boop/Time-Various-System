`timescale 1ns/1ps

module time_varying_system_tb;

reg clk;
reg reset;
reg [7:0] x;

wire [15:0] y;

time_varying_system uut (
    .clk(clk),
    .reset(reset),
    .x(x),
    .y(y)
);

always #5 clk = ~clk;

initial begin

    $dumpfile("time_varying_system.vcd");
    $dumpvars(0, time_varying_system_tb);

    $display("Time\tInput x\tOutput y");

    clk = 0;
    reset = 1;
    x = 10;

    #10;
    reset = 0;

    #10 x = 10;
    #10 x = 10;
    #10 x = 10;
    #10 x = 10;

    #10;

    $finish;

end

always @(posedge clk) begin
    if (!reset)
        $display("%0t\t%d\t%d", $time, x, y);
end

endmodule