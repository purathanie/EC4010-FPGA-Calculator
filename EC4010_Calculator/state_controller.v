module state_controller(
    input clk,
    input reset,
    input advance,

    output reg [2:0] state,

    output state_a_tens,
    output state_a_ones,
    output state_operation,
    output state_b_tens,
    output state_b_ones,
    output state_result
);

wire n2;
wire n1;
wire n0;

wire next2;
wire next1;
wire next0;


// --------------------------------
// Inverted state bits
// --------------------------------

not(n2, state[2]);
not(n1, state[1]);
not(n0, state[0]);


// --------------------------------
// State decoding
// --------------------------------

// S0 = 000
and(state_a_tens,
    n2, n1, n0);

// S1 = 001
and(state_a_ones,
    n2, n1, state[0]);

// S2 = 010
and(state_operation,
    n2, state[1], n0);

// S3 = 011
and(state_b_tens,
    n2, state[1], state[0]);

// S4 = 100
and(state_b_ones,
    state[2], n1, n0);

// S5 = 101
and(state_result,
    state[2], n1, state[0]);


// --------------------------------
// Next-state equations
//
// 000 -> 001
// 001 -> 010
// 010 -> 011
// 011 -> 100
// 100 -> 101
// 101 -> 000
// --------------------------------

or(next2,
   state_b_tens,
   state_b_ones);

or(next1,
   state_a_ones,
   state_operation);

or(next0,
   state_a_tens,
   state_operation,
   state_b_ones);


// --------------------------------
// State Flip-Flops
// --------------------------------

always @(posedge clk)
begin

    if (reset)
        state <= 3'b000;

    else if (advance)
    begin
        state[2] <= next2;
        state[1] <= next1;
        state[0] <= next0;
    end

end

endmodule