`timescale 1ns/1ps

module tb_arithmetic_core;

reg clk;
reg reset;
reg div_start;

reg [7:0] a_value;
reg [7:0] b_value;

reg a_sign;
reg b_sign;

reg [1:0] operation;

wire [7:0] result_mag;
wire result_sign;
wire result_error;
wire div_done;


// ======================================================
// Device Under Test
// ======================================================

arithmetic_core DUT(

    .clk(clk),
    .reset(reset),

    .div_start(div_start),

    .a_value(a_value),
    .b_value(b_value),

    .a_sign(a_sign),
    .b_sign(b_sign),

    .operation(operation),

    .result_mag(result_mag),
    .result_sign(result_sign),
    .result_error(result_error),

    .div_done(div_done)

);


// ======================================================
// 50 MHz clock
// Period = 20 ns
// ======================================================

initial
begin
    clk = 1'b0;
end

always #10 clk = ~clk;


// ======================================================
// Test sequence
// ======================================================

initial
begin

    reset = 1'b1;
    div_start = 1'b0;

    a_value = 8'd0;
    b_value = 8'd0;

    a_sign = 1'b0;
    b_sign = 1'b0;

    operation = 2'b00;

    #60;

    reset = 1'b0;

    // =================================================
    // TEST 1 : 25 + 13 = 38
    // =================================================

    a_value = 8'd25;
    b_value = 8'd13;

    a_sign = 1'b0;
    b_sign = 1'b0;

    operation = 2'b00;

    #100;


    // =================================================
    // TEST 2 : 25 - 13 = 12
    // =================================================

    operation = 2'b01;

    #100;


    // =================================================
    // TEST 3 : 13 - 25 = -12
    // =================================================

    a_value = 8'd13;
    b_value = 8'd25;

    operation = 2'b01;

    #100;


    // =================================================
    // TEST 4 : -25 + 13 = -12
    // =================================================

    a_value = 8'd25;
    b_value = 8'd13;

    a_sign = 1'b1;
    b_sign = 1'b0;

    operation = 2'b00;

    #100;


    // =================================================
    // TEST 5 : 12 x 3 = 36
    // =================================================

    a_value = 8'd12;
    b_value = 8'd3;

    a_sign = 1'b0;
    b_sign = 1'b0;

    operation = 2'b10;

    #100;


    // =================================================
    // TEST 6 : 20 x 10 = 200 -> ERROR
    // =================================================

    a_value = 8'd20;
    b_value = 8'd10;

    operation = 2'b10;

    #100;


    // =================================================
    // TEST 7 : 17 / 5 = 3
    // =================================================

    a_value = 8'd17;
    b_value = 8'd5;

    operation = 2'b11;

    div_start = 1'b1;
    #20;
    div_start = 1'b0;

    wait(div_done == 1'b1);

    #100;


    // =================================================
    // TEST 8 : 25 / 0 -> ERROR
    // =================================================

    #100;

    a_value = 8'd25;
    b_value = 8'd0;

    operation = 2'b11;

    div_start = 1'b1;
    #20;
    div_start = 1'b0;

    wait(div_done == 1'b1);

    #100;


    $stop;

end

endmodule