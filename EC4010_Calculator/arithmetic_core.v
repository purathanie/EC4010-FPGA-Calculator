module arithmetic_core(
    input        clk,
    input        reset,

    input        div_start,

    input  [7:0] a_value,
    input  [7:0] b_value,

    input        a_sign,
    input        b_sign,

    input  [1:0] operation,

    output [7:0] result_mag,
    output       result_sign,
    output       result_error,

    output       div_done
);


// ==================================================
// ADDITION signals
// ==================================================

wire [7:0] add_mag;
wire       add_sign;
wire       add_error;


// ==================================================
// SUBTRACTION signals
// ==================================================

wire [7:0] sub_mag;
wire       sub_sign;
wire       sub_error;


// ==================================================
// MULTIPLICATION signals
// ==================================================

wire [7:0] mul_mag;
wire       mul_sign;
wire       mul_error;


// ==================================================
// DIVISION signals
// ==================================================

wire [7:0] div_mag;
wire       div_sign;

wire       divide_by_zero;
wire       div_error;


// ==================================================
// SIGNED ADDITION
// ==================================================

signed_addsub ADD_UNIT(
    .a_value(a_value),
    .b_value(b_value),

    .a_sign(a_sign),
    .b_sign(b_sign),

    .sub_mode(1'b0),

    .result_mag(add_mag),
    .result_sign(add_sign)
);


// Addition range check

range_checker ADD_RANGE(
    .magnitude(add_mag),
    .out_of_range(add_error)
);


// ==================================================
// SIGNED SUBTRACTION
// ==================================================

signed_addsub SUB_UNIT(
    .a_value(a_value),
    .b_value(b_value),

    .a_sign(a_sign),
    .b_sign(b_sign),

    .sub_mode(1'b1),

    .result_mag(sub_mag),
    .result_sign(sub_sign)
);


// Subtraction range check

range_checker SUB_RANGE(
    .magnitude(sub_mag),
    .out_of_range(sub_error)
);


// ==================================================
// SIGNED MULTIPLICATION
// ==================================================

signed_multiplier MUL_UNIT(
    .a_value(a_value),
    .b_value(b_value),

    .a_sign(a_sign),
    .b_sign(b_sign),

    .result_mag(mul_mag),
    .result_sign(mul_sign),
    .out_of_range(mul_error)
);


// ==================================================
// SIGNED INTEGER DIVISION
// ==================================================

divider_8bit DIV_UNIT(
    .clk(clk),
    .reset(reset),
    .start(div_start),

    .dividend(a_value),
    .divisor(b_value),

    .dividend_sign(a_sign),
    .divisor_sign(b_sign),

    .quotient(div_mag),
    .result_sign(div_sign),

    .divide_by_zero(divide_by_zero),
    .done(div_done)
);


// Division error = division by zero

assign div_error = divide_by_zero;


// ==================================================
// FINAL RESULT SELECTOR
// ==================================================

result_selector RESULT_MUX(
    .operation(operation),

    .add_mag(add_mag),
    .add_sign(add_sign),
    .add_error(add_error),

    .sub_mag(sub_mag),
    .sub_sign(sub_sign),
    .sub_error(sub_error),

    .mul_mag(mul_mag),
    .mul_sign(mul_sign),
    .mul_error(mul_error),

    .div_mag(div_mag),
    .div_sign(div_sign),
    .div_error(div_error),

    .result_mag(result_mag),
    .result_sign(result_sign),
    .result_error(result_error)
);

endmodule