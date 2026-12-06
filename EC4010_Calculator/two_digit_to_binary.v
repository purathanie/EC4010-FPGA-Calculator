module two_digit_to_binary(
    input  [3:0] tens,
    input  [3:0] ones,
    output [7:0] number
);

wire [7:0] tens_x8;
wire [7:0] tens_x2;
wire [7:0] tens_x10;

wire [7:0] ones_ext;

wire carry1;
wire carry2;


// tens × 8
assign tens_x8 = {1'b0, tens, 3'b000};


// tens × 2
assign tens_x2 = {3'b000, tens, 1'b0};


// Extend ones digit to 8 bits
assign ones_ext = {4'b0000, ones};


// tens × 10 = tens × 8 + tens × 2
ripple_adder_8bit ADD_X10(
    .a(tens_x8),
    .b(tens_x2),
    .cin(1'b0),
    .sum(tens_x10),
    .cout(carry1)
);


// Final number = tens × 10 + ones
ripple_adder_8bit ADD_ONES(
    .a(tens_x10),
    .b(ones_ext),
    .cin(1'b0),
    .sum(number),
    .cout(carry2)
);

endmodule