module operand_builder(
    input  [3:0] a_tens,
    input  [3:0] a_ones,
    input  [3:0] b_tens,
    input  [3:0] b_ones,

    output [7:0] a_value,
    output [7:0] b_value
);


// Build operand A

two_digit_to_binary BUILD_A(
    .tens(a_tens),
    .ones(a_ones),
    .number(a_value)
);


// Build operand B

two_digit_to_binary BUILD_B(
    .tens(b_tens),
    .ones(b_ones),
    .number(b_value)
);

endmodule