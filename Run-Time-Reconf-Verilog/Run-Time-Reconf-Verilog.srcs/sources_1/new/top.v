`timescale 1ns / 1ps
module top(
    input clk, a, b,
    output reg [1:0] c,
    output [3:0] cnt_out
);

reg [24:0] cnt;
assign cnt_out = cnt[24 -: 4];

reg a_static, b_static;
wire [1:0] c_static;
func_block fb(
    .a(a_static),
    .b(b_static),
    .c(c_static),
    .clk(clk)
);

always@(posedge clk)
begin
    a_static <= a;
    b_static <= b;
    c <= c_static;
end

always@(posedge clk)
begin
    cnt <= cnt + 1;
end

endmodule
