module maxpool2x2 (
    input signed [31:0] a,b,c,d,
    output signed [31:0] max
);

wire signed [31:0] m1 = (a > b) ? a : b;
wire signed [31:0] m2 = (c > d) ? c : d;

assign max = (m1 > m2) ? m1 : m2;

endmodule