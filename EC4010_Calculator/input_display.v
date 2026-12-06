module input_display(
    input  [3:0] tens,
    input  [3:0] ones,
    input        sign,

    output [6:0] hex_sign,
    output [6:0] hex_tens,
    output [6:0] hex_ones
);


// ---------------------------------------
// Tens digit display
// ---------------------------------------

seven_segment_decoder INPUT_TENS(
    .digit(tens),
    .seg(hex_tens)
);


// ---------------------------------------
// Ones digit display
// ---------------------------------------

seven_segment_decoder INPUT_ONES(
    .digit(ones),
    .seg(hex_ones)
);


// ---------------------------------------
// Sign display
//
// Positive:
// 1111111 = blank
//
// Negative:
// 0111111 = minus
// ---------------------------------------

assign hex_sign[0] = 1'b1;
assign hex_sign[1] = 1'b1;
assign hex_sign[2] = 1'b1;
assign hex_sign[3] = 1'b1;
assign hex_sign[4] = 1'b1;
assign hex_sign[5] = 1'b1;

not(hex_sign[6], sign);

endmodule