`timescale 1ns/1ps

module digit_recognizer_tb;

reg clk;
reg rst;
wire [3:0] digit;
wire done;

integer i;

digit_recognizer uut (
    .clk(clk),
    .rst(rst),
    .digit(digit),
    .done(done)
);

// CLOCK
always #5 clk = ~clk;

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, digit_recognizer_tb);

    clk = 0;
    rst = 1;

    #20 rst = 0;

    // LOAD FILES
    $readmemh("mnist_image.txt", uut.image);
    $readmemh("conv_w.txt", uut.conv_w);
    $readmemh("fc_w.txt", uut.fc_w);
    $readmemh("fc_b.txt", uut.fc_b);

    uut.conv_b = 0;

    // WAIT
    wait(done);

    $display("------ FC OUTPUT ------");
    for(i=0;i<10;i=i+1)
        $display("fc_out[%0d] = %d", i, uut.fc_out[i]);

    $display("Predicted Digit = %d", digit);

    #20;
    $finish;
end

endmodule