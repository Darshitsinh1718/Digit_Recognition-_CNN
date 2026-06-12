`timescale 1ns/1ps

module digit_recognizer (
    input clk,
    input rst,
    output reg [3:0] digit,
    output reg done
);

// =====================
// STATES
// =====================
parameter IDLE=0, CONV=1, POOL=2, FC=3, ARGMAX=4, DONE=5;
reg [2:0] state = IDLE;

// =====================
// MEMORY
// =====================
reg signed [15:0] image [0:783];
reg signed [31:0] conv_out [0:675];
reg signed [31:0] relu_out [0:675];
reg signed [31:0] pool_out [0:168];
reg signed [15:0] flat [0:168];
reg signed [31:0] fc_out [0:9];

// =====================
// WEIGHTS
// =====================
reg signed [15:0] conv_w [0:8];
reg signed [15:0] conv_b;

reg signed [15:0] fc_w [0:1689];
reg signed [15:0] fc_b [0:9];

// =====================
// INDEX VARIABLES
// =====================
integer i,j,k;

// =====================
// TEMP VARIABLES
// =====================
reg signed [31:0] temp_conv;
reg signed [31:0] temp_pool;
reg signed [31:0] temp_fc;

reg [3:0] max_idx;
reg signed [31:0] max_val;

// =====================
// MAIN FSM
// =====================
always @(posedge clk or posedge rst) begin
    if(rst) begin
        state <= IDLE;
        done <= 0;
        digit <= 0;
    end else begin

        case(state)

        // =====================
        // IDLE
        // =====================
        IDLE: begin
            k = 0;
            state <= CONV;
        end

        // =====================
        // CONV + RELU
        // =====================
        CONV: begin
            for(i=0;i<26;i=i+1) begin
                for(j=0;j<26;j=j+1) begin
                    
                    temp_conv = conv_b;

                    temp_conv = temp_conv + ((image[i*28+j]   * conv_w[0]) >>> 8);
                    temp_conv = temp_conv + ((image[i*28+j+1] * conv_w[1]) >>> 8);
                    temp_conv = temp_conv + ((image[i*28+j+2] * conv_w[2]) >>> 8);

                    temp_conv = temp_conv + ((image[(i+1)*28+j]   * conv_w[3]) >>> 8);
                    temp_conv = temp_conv + ((image[(i+1)*28+j+1] * conv_w[4]) >>> 8);
                    temp_conv = temp_conv + ((image[(i+1)*28+j+2] * conv_w[5]) >>> 8);

                    temp_conv = temp_conv + ((image[(i+2)*28+j]   * conv_w[6]) >>> 8);
                    temp_conv = temp_conv + ((image[(i+2)*28+j+1] * conv_w[7]) >>> 8);
                    temp_conv = temp_conv + ((image[(i+2)*28+j+2] * conv_w[8]) >>> 8);

                    conv_out[k] = temp_conv;
                    relu_out[k] = (temp_conv > 0) ? temp_conv : 0;

                    k = k + 1;
                end
            end
            state <= POOL;
        end

        // =====================
        // MAXPOOL + FLATTEN
        // =====================
        POOL: begin
            k = 0;
            for(i=0;i<26;i=i+2) begin
                for(j=0;j<26;j=j+2) begin
                    
                    temp_pool = relu_out[i*26+j];

                    if(relu_out[i*26+j+1] > temp_pool)
                        temp_pool = relu_out[i*26+j+1];

                    if(relu_out[(i+1)*26+j] > temp_pool)
                        temp_pool = relu_out[(i+1)*26+j];

                    if(relu_out[(i+1)*26+j+1] > temp_pool)
                        temp_pool = relu_out[(i+1)*26+j+1];

                    pool_out[k] = temp_pool;
                    flat[k] = temp_pool[23:8];

                    k = k + 1;
                end
            end
            state <= FC;
        end

        // =====================
        // FULLY CONNECTED
        // =====================
        FC: begin
            for(i=0;i<10;i=i+1) begin
                temp_fc = fc_b[i];

                for(j=0;j<169;j=j+1) begin
                    temp_fc = temp_fc + ((flat[j] * fc_w[i*169+j]) >>> 8);
                end

                fc_out[i] = temp_fc;
            end
            state <= ARGMAX;
        end

        // =====================
        // ARGMAX
        // =====================
        ARGMAX: begin
            max_idx = 0;
            max_val = fc_out[0];

            for(i=1;i<10;i=i+1) begin
                if(fc_out[i] > max_val) begin
                    max_val = fc_out[i];
                    max_idx = i;
                end
            end

            digit <= max_idx;
            state <= DONE;
        end

        // =====================
        // DONE
        // =====================
        DONE: begin
            done <= 1;
        end

        endcase
    end
end

endmodule