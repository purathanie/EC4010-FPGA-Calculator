module calculator_top(

    input        MAX10_CLK1_50,

    input  [1:0] KEY,
    input  [9:0] SW,

    output [9:0] LEDR,

    output [6:0] HEX0,
    output [6:0] HEX1,
    output [6:0] HEX2,
    output [6:0] HEX3,
    output [6:0] HEX4,
    output [6:0] HEX5
);


// ============================================================
// INTERNAL WIRES
// ============================================================


// -------------------------
// Physical key signals
// -------------------------

wire key0_pressed;
wire key1_pressed;

wire hard_reset;

wire key0_level;
wire key1_level;

wire enter_pulse;
wire sign_pulse;


// -------------------------
// Switch encoder signals
// -------------------------

wire [3:0] digit;
wire       digit_valid;

wire [1:0] operation_encoded;
wire       operation_valid;


// -------------------------
// State machine signals
// -------------------------

wire [2:0] state;

wire state_a_tens;
wire state_a_ones;
wire state_operation;
wire state_b_tens;
wire state_b_ones;
wire state_result;

wire state_advance;


// -------------------------
// Register load signals
// -------------------------

wire load_a_tens;
wire load_a_ones;
wire load_operation;
wire load_b_tens;
wire load_b_ones;


// -------------------------
// Stored input values
// -------------------------

wire [3:0] a_tens;
wire [3:0] a_ones;

wire [3:0] b_tens;
wire [3:0] b_ones;

wire [1:0] operation;


// -------------------------
// Sign storage
// -------------------------

wire a_sign;
wire b_sign;


// -------------------------
// Binary operand values
// -------------------------

wire [7:0] a_value;
wire [7:0] b_value;


// -------------------------
// Arithmetic signals
// -------------------------

wire       div_start;
wire       div_done;

wire [7:0] result_mag;
wire       result_sign;
wire       result_error;


// -------------------------
// New calculation/reset
// -------------------------

wire new_calculation;
wire data_reset;


// -------------------------
// Input display selection
// -------------------------

wire [3:0] display_tens;
wire [3:0] display_ones;
wire       display_sign;


// -------------------------
// Operation LED signals
// -------------------------

wire n_op1;
wire n_op0;

wire op_add;
wire op_sub;
wire op_mul;
wire op_div;

wire operation_active;


// ============================================================
// DE10-LITE KEYS ARE ACTIVE LOW
//
// Not pressed = 1
// Pressed     = 0
//
// Convert them to active-high signals.
// ============================================================

not(key0_pressed, KEY[0]);
not(key1_pressed, KEY[1]);


// ============================================================
// CLEAR / RESET
//
// Press KEY0 + KEY1 together.
// ============================================================

and(hard_reset,
    key0_pressed,
    key1_pressed);


// ============================================================
// DEBOUNCE BOTH KEYS
// ============================================================

key_debouncer_dual KEY_DEBOUNCE(

    .clk(MAX10_CLK1_50),
    .reset(hard_reset),

    .key0_raw(key0_pressed),
    .key1_raw(key1_pressed),

    .key0_level(key0_level),
    .key1_level(key1_level)

);


// ============================================================
// GENERATE ONE-CLOCK PULSES
//
// KEY0 = ENTER / NEXT
// KEY1 = SIGN TOGGLE
// ============================================================

button_pulse ENTER_BUTTON(

    .clk(MAX10_CLK1_50),
    .reset(hard_reset),

    .button(key0_level),

    .pulse(enter_pulse)

);


button_pulse SIGN_BUTTON(

    .clk(MAX10_CLK1_50),
    .reset(hard_reset),

    .button(key1_level),

    .pulse(sign_pulse)

);


// ============================================================
// DECIMAL DIGIT ENCODER
//
// SW0 -> 0
// SW1 -> 1
// ...
// SW9 -> 9
// ============================================================

switch_encoder DIGIT_ENCODER(

    .sw(SW),

    .digit(digit),
    .valid(digit_valid)

);


// ============================================================
// OPERATION ENCODER
//
// SW0 = ADD
// SW1 = SUB
// SW2 = MUL
// SW3 = DIV
// ============================================================

operation_encoder OP_ENCODER(

    .sw(SW[3:0]),

    .operation(operation_encoded),
    .valid(operation_valid)

);


// ============================================================
// MAIN CALCULATOR STATE MACHINE
// ============================================================

state_controller STATE_MACHINE(

    .clk(MAX10_CLK1_50),
    .reset(hard_reset),

    .advance(state_advance),

    .state(state),

    .state_a_tens(state_a_tens),
    .state_a_ones(state_a_ones),
    .state_operation(state_operation),
    .state_b_tens(state_b_tens),
    .state_b_ones(state_b_ones),
    .state_result(state_result)

);


// ============================================================
// CONTROL LOGIC
// ============================================================

control_logic CONTROLLER(

    .clk(MAX10_CLK1_50),
    .reset(hard_reset),

    .enter_pulse(enter_pulse),

    .digit_valid(digit_valid),
    .operation_valid(operation_valid),

    .state_a_tens(state_a_tens),
    .state_a_ones(state_a_ones),
    .state_operation(state_operation),
    .state_b_tens(state_b_tens),
    .state_b_ones(state_b_ones),
    .state_result(state_result),

    .operation(operation),

    .state_advance(state_advance),

    .load_a_tens(load_a_tens),
    .load_a_ones(load_a_ones),
    .load_operation(load_operation),
    .load_b_tens(load_b_tens),
    .load_b_ones(load_b_ones),

    .div_start(div_start)

);


// ============================================================
// DETECT START OF A NEW CALCULATION
//
// In RESULT state, pressing KEY0 moves back to A_TENS.
// At that moment old data is cleared.
// ============================================================

and(new_calculation,
    state_result,
    state_advance);


or(data_reset,
   hard_reset,
   new_calculation);


// ============================================================
// INPUT STORAGE
// ============================================================

input_storage INPUT_MEMORY(

    .clk(MAX10_CLK1_50),
    .reset(data_reset),

    .digit_in(digit),
    .operation_in(operation_encoded),

    .load_a_tens(load_a_tens),
    .load_a_ones(load_a_ones),
    .load_operation(load_operation),
    .load_b_tens(load_b_tens),
    .load_b_ones(load_b_ones),

    .a_tens(a_tens),
    .a_ones(a_ones),

    .operation(operation),

    .b_tens(b_tens),
    .b_ones(b_ones)

);


// ============================================================
// SIGN STORAGE
// ============================================================

sign_storage SIGN_MEMORY(

    .clk(MAX10_CLK1_50),
    .reset(data_reset),

    .sign_pulse(sign_pulse),

    .state_a_tens(state_a_tens),
    .state_a_ones(state_a_ones),

    .state_b_tens(state_b_tens),
    .state_b_ones(state_b_ones),

    .a_sign(a_sign),
    .b_sign(b_sign)

);


// ============================================================
// BUILD A AND B VALUES
//
// Example:
//
// A tens = 2
// A ones = 5
//
// A value = 25
// ============================================================

operand_builder OPERANDS(

    .a_tens(a_tens),
    .a_ones(a_ones),

    .b_tens(b_tens),
    .b_ones(b_ones),

    .a_value(a_value),
    .b_value(b_value)

);


// ============================================================
// ARITHMETIC CORE
//
// ADD / SUB / MUL / DIV
// are implemented as parallel hardware modules.
// ============================================================

arithmetic_core ARITHMETIC(

    .clk(MAX10_CLK1_50),
    .reset(data_reset),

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


// ============================================================
// SELECT A OR B FOR INPUT DISPLAY
// ============================================================

input_display_selector INPUT_SELECT(

    .a_tens(a_tens),
    .a_ones(a_ones),
    .a_sign(a_sign),

    .b_tens(b_tens),
    .b_ones(b_ones),
    .b_sign(b_sign),

    .state_b_tens(state_b_tens),
    .state_b_ones(state_b_ones),
    .state_result(state_result),

    .display_tens(display_tens),
    .display_ones(display_ones),
    .display_sign(display_sign)

);


// ============================================================
// INPUT DISPLAYS
//
// HEX2 = Sign
// HEX1 = Tens
// HEX0 = Ones
// ============================================================

input_display INPUT_DISPLAYS(

    .tens(display_tens),
    .ones(display_ones),
    .sign(display_sign),

    .hex_sign(HEX2),
    .hex_tens(HEX1),
    .hex_ones(HEX0)

);


// ============================================================
// RESULT DISPLAYS
//
// HEX5 = Sign
// HEX4 = Tens
// HEX3 = Ones
//
// Error:
//
//  EE
//
// or:
//
// -EE
// ============================================================

result_display RESULT_DISPLAYS(

    .magnitude(result_mag),
    .sign(result_sign),
    .error(result_error),

    .hex_sign(HEX5),
    .hex_tens(HEX4),
    .hex_ones(HEX3)

);


// ============================================================
// OPERATION LEDs
// ============================================================

not(n_op1, operation[1]);
not(n_op0, operation[0]);


// 00 = ADD

and(op_add,
    n_op1,
    n_op0);


// 01 = SUB

and(op_sub,
    n_op1,
    operation[0]);


// 10 = MUL

and(op_mul,
    operation[1],
    n_op0);


// 11 = DIV

and(op_div,
    operation[1],
    operation[0]);


// LEDs only become active after operation selection

or(operation_active,
   state_b_tens,
   state_b_ones,
   state_result);


and(LEDR[0],
    operation_active,
    op_add);

and(LEDR[1],
    operation_active,
    op_sub);

and(LEDR[2],
    operation_active,
    op_mul);

and(LEDR[3],
    operation_active,
    op_div);


// Unused LEDs

assign LEDR[8:4] = 5'b00000;


// LEDR9 indicates error

and(LEDR[9],
    result_error,
    state_result);


endmodule