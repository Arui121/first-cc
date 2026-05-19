`timescale 1ns / 1ps

module key_scan (
    input  wire [7:0] key_c_r,
    output reg  [3:0] key_value
);

always @(*) begin
    case (key_c_r)
        8'b0001_0001: key_value = 4'h1;
        8'b0010_0001: key_value = 4'h2;
        8'b0100_0001: key_value = 4'h3;
        8'b1000_0001: key_value = 4'hc;
        8'b0001_0010: key_value = 4'h4;
        8'b0010_0010: key_value = 4'h5;
        8'b0100_0010: key_value = 4'h6;
        8'b1000_0010: key_value = 4'hd;
        8'b0001_0100: key_value = 4'h7;
        8'b0010_0100: key_value = 4'h8;
        8'b0100_0100: key_value = 4'h9;
        8'b1000_0100: key_value = 4'he;
        8'b0001_1000: key_value = 4'ha;
        8'b0010_1000: key_value = 4'h0;
        8'b0100_1000: key_value = 4'hb;
        8'b1000_1000: key_value = 4'hf;
        default:       key_value = 4'h0;
    endcase
end

endmodule
