`timescale 1ns / 1ps

module password_lock_tb;

reg         clk;
reg         rst_n;
reg  [7:0]  key_c_r;
wire        led;
wire [7:0]  seg_h;
wire [3:0]  an;

password_lock uut (
    .clk    (clk),
    .rst_n  (rst_n),
    .key_c_r(key_c_r),
    .led    (led),
    .seg_h  (seg_h),
    .an     (an)
);

initial clk = 0;
always #20 clk = ~clk;  // 25MHz

initial begin
    rst_n   = 0;
    key_c_r = 8'h00;

    #200 rst_n = 1;
    #100;

    // Input password "9765"
    // Key 9: row3 col3 -> key_c_r = 8'b0100_0100
    key_c_r = 8'b0100_0100;  // 9
    #200000;
    key_c_r = 8'h00;
    #200000;

    // Key 7: row3 col1 -> key_c_r = 8'b0001_0100
    key_c_r = 8'b0001_0100;  // 7
    #200000;
    key_c_r = 8'h00;
    #200000;

    // Key 6: row2 col3 -> key_c_r = 8'b0100_0010
    key_c_r = 8'b0100_0010;  // 6
    #200000;
    key_c_r = 8'h00;
    #200000;

    // Key 5: row2 col2 -> key_c_r = 8'b0010_0010
    key_c_r = 8'b0010_0010;  // 5
    #200000;
    key_c_r = 8'h00;
    #500000;

    // 5th key press to acknowledge
    key_c_r = 8'b0001_0001;  // 1
    #200000;
    key_c_r = 8'h00;
    #500000;

    // Test wrong password "1234"
    key_c_r = 8'b0001_0001;  // 1
    #200000;
    key_c_r = 8'h00;
    #200000;

    key_c_r = 8'b0010_0001;  // 2
    #200000;
    key_c_r = 8'h00;
    #200000;

    key_c_r = 8'b0100_0001;  // 3
    #200000;
    key_c_r = 8'h00;
    #200000;

    key_c_r = 8'b0001_0010;  // 4
    #200000;
    key_c_r = 8'h00;
    #500000;

    $display("Simulation done. led=%b (expect blink for wrong password)", led);
    $finish;
end

initial begin
    $monitor("time=%0t led=%b key_c_r=%h", $time, led, key_c_r);
end

endmodule
