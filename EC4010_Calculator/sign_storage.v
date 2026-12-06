module sign_storage(
    input clk,
    input reset,
    input sign_pulse,

    input state_a_tens,
    input state_a_ones,
    input state_b_tens,
    input state_b_ones,

    output reg a_sign,
    output reg b_sign
);

wire a_input_state;
wire b_input_state;

wire toggle_a;
wire toggle_b;

wire a_next;
wire b_next;


// --------------------------------
// Detect whether we are entering A
// or B
// --------------------------------

or(a_input_state,
   state_a_tens,
   state_a_ones);

or(b_input_state,
   state_b_tens,
   state_b_ones);


// --------------------------------
// Generate toggle signals
// --------------------------------

and(toggle_a,
    sign_pulse,
    a_input_state);

and(toggle_b,
    sign_pulse,
    b_input_state);


// --------------------------------
// Toggle sign using XOR
// --------------------------------

xor(a_next,
    a_sign,
    toggle_a);

xor(b_next,
    b_sign,
    toggle_b);


// --------------------------------
// Sign flip-flops
// --------------------------------

always @(posedge clk)
begin

    if (reset)
    begin
        a_sign <= 1'b0;
        b_sign <= 1'b0;
    end

    else
    begin
        a_sign <= a_next;
        b_sign <= b_next;
    end

end

endmodule