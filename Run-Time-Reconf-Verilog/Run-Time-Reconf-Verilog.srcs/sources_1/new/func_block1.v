`timescale 1ns / 1ps
module func_block(
    input a, b, clk,
    output reg [1:0] c
);

reg a_, b_;
always@(posedge clk)
begin
    a_ <= a;
    b_ <= b;
    c <= {~a_, b_};
end
endmodule
