module conv3x3 (
    input clk,
    input signed [15:0] x0,x1,x2,x3,x4,x5,x6,x7,x8,
    input signed [15:0] w0,w1,w2,w3,w4,w5,w6,w7,w8,
    input signed [15:0] bias,
    output reg signed [31:0] out
);

always @(posedge clk) begin
    out <= bias +
           ((x0*w0)>>>8)+((x1*w1)>>>8)+((x2*w2)>>>8)+
           ((x3*w3)>>>8)+((x4*w4)>>>8)+((x5*w5)>>>8)+
           ((x6*w6)>>>8)+((x7*w7)>>>8)+((x8*w8)>>>8);
end

endmodule