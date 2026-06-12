module fc_layer (
    input signed [15:0] in [0:9],
    output reg signed [31:0] out [0:9]
);

integer i;

always @(*) begin
    for(i = 0; i < 10; i = i + 1) begin
        out[i] = in[i] * 2; // dummy weights for testing
    end
end

endmodule