`timescale 1ns / 1ps

module password_in (
    input  wire        clk,
    input  wire        rst_n,
    input  wire [3:0]  pw_in,
    output reg  [15:0] pw_value
);

localparam S0 = 2'd0,
           S1 = 2'd1,
           S2 = 2'd2,
           S3 = 2'd3;

reg [1:0] state;

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        state    <= S0;
        pw_value <= 16'd0;
    end else begin
        case (state)
            S0: begin
                state    <= S1;
                pw_value <= {pw_in, 12'd0};
            end
            S1: begin
                state    <= S2;
                pw_value <= {pw_value[15:12], pw_in, 8'd0};
            end
            S2: begin
                state    <= S3;
                pw_value <= {pw_value[15:8], pw_in, 4'd0};
            end
            S3: begin
                state    <= S0;
                pw_value <= {pw_value[15:4], pw_in};
            end
            default: state <= S0;
        endcase
    end
end

endmodule
