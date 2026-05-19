`timescale 1ns / 1ps

module password_compare #(
    parameter PASSWORD = 16'b1001_0111_0110_0101
)(
    input  wire       clk,
    input  wire       rst_n,
    input  wire [3:0] pw_in,
    output wire [1:0] led_state
);

localparam LED_ON    = 2'b00,
           LED_BLINK = 2'b10,
           LED_OFF   = 2'b11;

localparam S0 = 3'd0,
           S1 = 3'd1,
           S2 = 3'd2,
           S3 = 3'd3,
           S4 = 3'd4,
           E1 = 3'd5,
           E2 = 3'd6,
           E3 = 3'd7,
           E4 = 3'd8;

reg [3:0] state;

always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        state <= S0;
    else begin
        case (state)
            S0: state <= (PASSWORD[15:12] == pw_in) ? S1 : E1;
            S1: state <= (PASSWORD[11:8]  == pw_in) ? S2 : E2;
            S2: state <= (PASSWORD[7:4]   == pw_in) ? S3 : E3;
            S3: state <= (PASSWORD[3:0]   == pw_in) ? S4 : E4;
            S4: state <= S0;
            E1: state <= E2;
            E2: state <= E3;
            E3: state <= E4;
            E4: state <= S0;
            default: state <= S0;
        endcase
    end
end

assign led_state = (state == S4) ? LED_ON :
                   (state == E4) ? LED_BLINK : LED_OFF;

endmodule
