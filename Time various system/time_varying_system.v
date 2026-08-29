module time_varying_system (
    input clk,
    input reset,
    input [7:0] x,
    output reg [15:0] y
);

reg [7:0] n;

always @(posedge clk or posedge reset) begin
    if (reset) begin
        n <= 8'd0;
        y <= 16'd0;
    end
    else begin
        y <= x * (n + 1);
        n <= n + 1;
    end
end

endmodule