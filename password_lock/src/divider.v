`timescale 1ns / 1ps

module divider #(
    parameter CLK_FREQ     = 25000000,
    parameter CLK_OUT_FREQ = 1000
)(
    input  wire clk,
    input  wire rst_n,
    output reg  clk_out
);

localparam HALF_DIV = CLK_FREQ / (2 * CLK_OUT_FREQ);
localparam CNT_W = $clog2(HALF_DIV);

reg [CNT_W-1:0] cnt;

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        cnt     <= 0;
        clk_out <= 0;
    end else if (cnt == HALF_DIV - 1) begin
        cnt     <= 0;
        clk_out <= ~clk_out;
    end else begin
        cnt <= cnt + 1'b1;
    end
end

endmodule
