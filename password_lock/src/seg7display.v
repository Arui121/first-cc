`timescale 1ns / 1ps

module seg7display (
    input  wire        clk,
    input  wire        rst_n,
    input  wire [15:0] data,
    output reg  [7:0]  seg,
    output reg  [3:0]  an
);

reg [1:0] sel;
reg [3:0] digit;

always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        sel <= 2'd0;
    else
        sel <= sel + 1'b1;
end

always @(*) begin
    case (sel)
        2'd0: begin an = 4'b1110; digit = data[3:0];   end
        2'd1: begin an = 4'b1101; digit = data[7:4];   end
        2'd2: begin an = 4'b1011; digit = data[11:8];  end
        2'd3: begin an = 4'b0111; digit = data[15:12]; end
    endcase
end

always @(*) begin
    case (digit)
        4'h0: seg = 8'hc0;
        4'h1: seg = 8'hf9;
        4'h2: seg = 8'ha4;
        4'h3: seg = 8'hb0;
        4'h4: seg = 8'h99;
        4'h5: seg = 8'h92;
        4'h6: seg = 8'h82;
        4'h7: seg = 8'hf8;
        4'h8: seg = 8'h80;
        4'h9: seg = 8'h90;
        4'ha: seg = 8'h88;
        4'hb: seg = 8'h83;
        4'hc: seg = 8'hc6;
        4'hd: seg = 8'ha1;
        4'he: seg = 8'h86;
        4'hf: seg = 8'h8e;
    endcase
end

endmodule
