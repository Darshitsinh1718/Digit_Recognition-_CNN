module argmax (
    input signed [31:0] in0,in1,in2,in3,in4,
    input signed [31:0] in5,in6,in7,in8,in9,
    output reg [3:0] digit
);

reg signed [31:0] arr [0:9];
integer i;

always @(*) begin
    arr[0]=in0; arr[1]=in1; arr[2]=in2; arr[3]=in3; arr[4]=in4;
    arr[5]=in5; arr[6]=in6; arr[7]=in7; arr[8]=in8; arr[9]=in9;

    digit = 0;

    for(i = 1; i < 10; i = i + 1)
        if(arr[i] > arr[digit])
            digit = i;
end

endmodule