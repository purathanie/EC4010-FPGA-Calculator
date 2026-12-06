`timescale 1ns/1ps

module tb_calculator_top;

reg         MAX10_CLK1_50;
reg  [1:0]  KEY;
reg  [9:0]  SW;

wire [9:0] LEDR;

wire [6:0] HEX0;
wire [6:0] HEX1;
wire [6:0] HEX2;
wire [6:0] HEX3;
wire [6:0] HEX4;
wire [6:0] HEX5;


// =====================================================
// DUT
// =====================================================

calculator_top DUT(

    .MAX10_CLK1_50(MAX10_CLK1_50),

    .KEY(KEY),
    .SW(SW),

    .LEDR(LEDR),

    .HEX0(HEX0),
    .HEX1(HEX1),
    .HEX2(HEX2),
    .HEX3(HEX3),
    .HEX4(HEX4),
    .HEX5(HEX5)

);


// =====================================================
// 50 MHz clock
// =====================================================

initial
    MAX10_CLK1_50 = 1'b0;

always #10 MAX10_CLK1_50 = ~MAX10_CLK1_50;


// =====================================================
// Fast ENTER pulse for simulation
//
// Physical debouncer is bypassed only to make
// simulation faster.
// =====================================================

task press_enter;
begin

    force DUT.enter_pulse = 1'b1;
    #20;

    force DUT.enter_pulse = 1'b0;
    #20;

    release DUT.enter_pulse;

    #40;

end
endtask


// =====================================================
// Main Test
//
// 25 + 13 = 38
// =====================================================

initial
begin

    KEY = 2'b11;
    SW  = 10'b0000000000;

    // -------------------------------------------------
    // RESET
    //
    // DE10-Lite KEY buttons are active-low.
    // KEY0 + KEY1 together = reset
    // -------------------------------------------------

    #40;

    KEY = 2'b00;

    #60;

    KEY = 2'b11;

    #60;


    // =================================================
    // A TENS = 2
    // SW2
    // =================================================

    SW = 10'b0000000100;

    #40;

    press_enter();

    SW = 10'b0000000000;

    #40;


    // =================================================
    // A ONES = 5
    // SW5
    // =================================================

    SW = 10'b0000100000;

    #40;

    press_enter();

    SW = 10'b0000000000;

    #40;


    // =================================================
    // OPERATION = ADD
    //
    // SW0
    // =================================================

    SW = 10'b0000000001;

    #40;

    press_enter();

    SW = 10'b0000000000;

    #40;


    // =================================================
    // B TENS = 1
    // SW1
    // =================================================

    SW = 10'b0000000010;

    #40;

    press_enter();

    SW = 10'b0000000000;

    #40;


    // =================================================
    // B ONES = 3
    // SW3
    // =================================================

    SW = 10'b0000001000;

    #40;

    press_enter();

    SW = 10'b0000000000;

    #200;


    // =================================================
    // Expected:
    //
    // A = 25
    // B = 13
    // Operation = ADD
    // Result = 38
    // State = RESULT
    // =================================================

    $display("----------------------------------------");
    $display("A value      = %d", DUT.a_value);
    $display("B value      = %d", DUT.b_value);
    $display("Operation    = %b", DUT.operation);
    $display("Result Mag   = %d", DUT.result_mag);
    $display("Result Sign  = %b", DUT.result_sign);
    $display("Result Error = %b", DUT.result_error);
    $display("State        = %b", DUT.state);
    $display("----------------------------------------");


    #100;

    $stop;

end

endmodule