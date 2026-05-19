`timescale 1ns / 1ps

module lock_result (
    input  wire       clk,
    input  wire [1:0] led_state,
    output reg  led
);

localparam LED_ON    = 2'b00,
           LED_OFF   = 2'b11,
           LED_BLINK = 2'b10;

reg [23:0] cnt;

always @(posedge clk) begin
    cnt <= cnt + 1'b1;
    case (led_state)
        LED_ON:    led <= 1'b1;
        LED_OFF:   led <= 1'b0;
        LED_BLINK: led <= cnt[23];
        default:   led <= 1'b0;
    endcase
end

endmodule
