`timescale 1ns/1ps

module tb_calculator_division;

reg        MAX10_CLK1_50;
reg [1:0]  KEY;
reg [9:0]  SW;

wire [9:0] LEDR;
wire [6:0] HEX0, HEX1, HEX2;
wire [6:0] HEX3, HEX4, HEX5;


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
// TEST: 17 / 5 = 3
// =====================================================

initial
begin

    KEY = 2'b11;
    SW  = 10'b0000000000;


    // RESET
    #40;

    KEY = 2'b00;

    #60;

    KEY = 2'b11;

    #60;


    // =================================================
    // A = 17
    // =================================================

    // A tens = 1 → SW1
    SW = 10'b0000000010;

    #40;

    press_enter();

    SW = 10'b0000000000;

    #40;


    // A ones = 7 → SW7
    SW = 10'b0010000000;

    #40;

    press_enter();

    SW = 10'b0000000000;

    #40;


    // =================================================
    // Operation = DIV
    //
    // SW3
    // =================================================

    SW = 10'b0000001000;

    #40;

    press_enter();

    SW = 10'b0000000000;

    #40;


    // =================================================
    // B = 05
    // =================================================

    // B tens = 0 → SW0
    SW = 10'b0000000001;

    #40;

    press_enter();

    SW = 10'b0000000000;

    #40;


    // B ones = 5 → SW5
    SW = 10'b0000100000;

    #40;

    press_enter();

    SW = 10'b0000000000;


    // =================================================
    // Wait until divider finishes
    // =================================================

    wait(DUT.div_done == 1'b1);

    #100;


    // =================================================
    // Expected: 17 / 5 = 3
    // =================================================

    $display("----------------------------------------");
    $display("DIVISION TEST");
    $display("A value      = %d", DUT.a_value);
    $display("B value      = %d", DUT.b_value);
    $display("Operation    = %b", DUT.operation);
    $display("Result Mag   = %d", DUT.result_mag);
    $display("Result Sign  = %b", DUT.result_sign);
    $display("Result Error = %b", DUT.result_error);
    $display("Div Done     = %b", DUT.div_done);
    $display("State        = %b", DUT.state);
    $display("HEX5 Sign    = %b", HEX5);
    $display("HEX4 Tens    = %b", HEX4);
    $display("HEX3 Ones    = %b", HEX3);
    $display("----------------------------------------");


    #100;

    $stop;

end

endmodule