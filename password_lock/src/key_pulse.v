`timescale 1ns / 1ps

module key_pulse (
    input  wire clk,
    input  wire key,
    output wire pulse
);

reg key_r1, key_r2;

always @(posedge clk) begin
    key_r1 <= key;
    key_r2 <= key_r1;
end

assign pulse = key_r1 & ~key_r2;

endmodule
