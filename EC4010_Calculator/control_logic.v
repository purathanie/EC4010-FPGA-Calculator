module control_logic(
    input        clk,
    input        reset,

    input        enter_pulse,

    input        digit_valid,
    input        operation_valid,

    input        state_a_tens,
    input        state_a_ones,
    input        state_operation,
    input        state_b_tens,
    input        state_b_ones,
    input        state_result,

    input  [1:0] operation,

    output       state_advance,

    output       load_a_tens,
    output       load_a_ones,
    output       load_operation,
    output       load_b_tens,
    output       load_b_ones,

    output reg   div_start
);


// ==================================================
// Detect digit-entry states
// ==================================================

wire digit_state;

or(digit_state,
   state_a_tens,
   state_a_ones,
   state_b_tens,
   state_b_ones);


// ==================================================
// Check whether input is valid for current state
// ==================================================

wire digit_ok;
wire operation_ok;
wire result_ok;

and(digit_ok,
    digit_state,
    digit_valid);

and(operation_ok,
    state_operation,
    operation_valid);

assign result_ok = state_result;


// ==================================================
// Calculator may advance only when valid input exists
// ==================================================

wire can_advance;

or(can_advance,
   digit_ok,
   operation_ok,
   result_ok);

and(state_advance,
    enter_pulse,
    can_advance);


// ==================================================
// Register load signals
// ==================================================

and(load_a_tens,
    state_advance,
    state_a_tens);

and(load_a_ones,
    state_advance,
    state_a_ones);

and(load_operation,
    state_advance,
    state_operation);

and(load_b_tens,
    state_advance,
    state_b_tens);

and(load_b_ones,
    state_advance,
    state_b_ones);


// ==================================================
// Detect division operation
//
// operation = 11 → DIV
// ==================================================

wire operation_is_div;

and(operation_is_div,
    operation[1],
    operation[0]);


// ==================================================
// Request division after B_ONES is accepted
// ==================================================

wire div_request;

and(div_request,
    load_b_ones,
    operation_is_div);


// ==================================================
// One-clock delayed division start pulse
//
// This delay is IMPORTANT.
// It allows B_ONES register to update first.
// ==================================================

always @(posedge clk)
begin

    if (reset)
        div_start <= 1'b0;

    else
        div_start <= div_request;

end

endmodule