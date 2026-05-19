`timescale 1ns / 1ps

module password_lock (
    input  wire        clk,
    input  wire        rst_n,
    input  wire [7:0]  key_c_r,
    output wire        led,
    output wire [7:0]  seg_h,
    output wire [3:0]  an
);

wire clk_10khz;
divider #(
    .CLK_FREQ    (25000000),
    .CLK_OUT_FREQ(10000)
) U0 (
    .clk    (clk),
    .rst_n  (rst_n),
    .clk_out(clk_10khz)
);

wire pulse;
key_pulse U1 (
    .clk   (clk_10khz),
    .key   (|key_c_r),
    .pulse (pulse)
);

wire [3:0] key_value;
key_scan U2 (
    .key_c_r  (key_c_r),
    .key_value(key_value)
);

wire [1:0] led_state;
password_compare #(
    .PASSWORD(16'b1001_0111_0110_0101)
) U5 (
    .clk      (pulse),
    .rst_n    (rst_n),
    .pw_in    (key_value),
    .led_state(led_state)
);

lock_result U6 (
    .clk      (clk),
    .led_state(led_state),
    .led      (led)
);

wire clk_1khz;
divider #(
    .CLK_FREQ    (25000000),
    .CLK_OUT_FREQ(1000)
) U3 (
    .clk    (clk),
    .rst_n  (rst_n),
    .clk_out(clk_1khz)
);

wire [15:0] password;
password_in U7 (
    .clk     (pulse),
    .rst_n   (rst_n),
    .pw_in   (key_value),
    .pw_value(password)
);

seg7display U4_H (
    .clk  (clk_1khz),
    .rst_n(rst_n),
    .data (password),
    .seg  (seg_h),
    .an   (an)
);

endmodule
