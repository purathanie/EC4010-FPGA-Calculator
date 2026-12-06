module result_display(
    input  [7:0] magnitude,
    input        sign,
    input        error,

    output [6:0] hex_sign,
    output [6:0] hex_tens,
    output [6:0] hex_ones
);

wire [3:0] tens;
wire [3:0] ones;

wire [6:0] normal_tens;
wire [6:0] normal_ones;

wire n_error;
wire n_sign;


// ==================================================
// Convert binary magnitude to decimal digits
// ==================================================

binary_to_decimal BIN_TO_DEC(
    .magnitude(magnitude),
    .tens(tens),
    .ones(ones)
);


// ==================================================
// Decode decimal digits to 7-segment
// ==================================================

seven_segment_decoder DEC_TENS(
    .digit(tens),
    .seg(normal_tens)
);

seven_segment_decoder DEC_ONES(
    .digit(ones),
    .seg(normal_ones)
);


// ==================================================
// Inverted control signals
// ==================================================

not(n_error, error);
not(n_sign, sign);


// ==================================================
// Tens display
//
// Normal → decimal tens
// Error  → E
//
// Active-low E = 7'b0000110
// ==================================================

wire [6:0] tens_normal_sel;
wire [6:0] tens_error_sel;

and(tens_normal_sel[0], normal_tens[0], n_error);
and(tens_normal_sel[1], normal_tens[1], n_error);
and(tens_normal_sel[2], normal_tens[2], n_error);
and(tens_normal_sel[3], normal_tens[3], n_error);
and(tens_normal_sel[4], normal_tens[4], n_error);
and(tens_normal_sel[5], normal_tens[5], n_error);
and(tens_normal_sel[6], normal_tens[6], n_error);


// E pattern = 0000110
// bit order = [g f e d c b a]

and(tens_error_sel[0], 1'b0, error);
and(tens_error_sel[1], 1'b1, error);
and(tens_error_sel[2], 1'b1, error);
and(tens_error_sel[3], 1'b0, error);
and(tens_error_sel[4], 1'b0, error);
and(tens_error_sel[5], 1'b0, error);
and(tens_error_sel[6], 1'b0, error);


or(hex_tens[0], tens_normal_sel[0], tens_error_sel[0]);
or(hex_tens[1], tens_normal_sel[1], tens_error_sel[1]);
or(hex_tens[2], tens_normal_sel[2], tens_error_sel[2]);
or(hex_tens[3], tens_normal_sel[3], tens_error_sel[3]);
or(hex_tens[4], tens_normal_sel[4], tens_error_sel[4]);
or(hex_tens[5], tens_normal_sel[5], tens_error_sel[5]);
or(hex_tens[6], tens_normal_sel[6], tens_error_sel[6]);


// ==================================================
// Ones display
//
// Normal → decimal ones
// Error  → E
// ==================================================

wire [6:0] ones_normal_sel;
wire [6:0] ones_error_sel;

and(ones_normal_sel[0], normal_ones[0], n_error);
and(ones_normal_sel[1], normal_ones[1], n_error);
and(ones_normal_sel[2], normal_ones[2], n_error);
and(ones_normal_sel[3], normal_ones[3], n_error);
and(ones_normal_sel[4], normal_ones[4], n_error);
and(ones_normal_sel[5], normal_ones[5], n_error);
and(ones_normal_sel[6], normal_ones[6], n_error);


// E pattern = 0000110

and(ones_error_sel[0], 1'b0, error);
and(ones_error_sel[1], 1'b1, error);
and(ones_error_sel[2], 1'b1, error);
and(ones_error_sel[3], 1'b0, error);
and(ones_error_sel[4], 1'b0, error);
and(ones_error_sel[5], 1'b0, error);
and(ones_error_sel[6], 1'b0, error);


or(hex_ones[0], ones_normal_sel[0], ones_error_sel[0]);
or(hex_ones[1], ones_normal_sel[1], ones_error_sel[1]);
or(hex_ones[2], ones_normal_sel[2], ones_error_sel[2]);
or(hex_ones[3], ones_normal_sel[3], ones_error_sel[3]);
or(hex_ones[4], ones_normal_sel[4], ones_error_sel[4]);
or(hex_ones[5], ones_normal_sel[5], ones_error_sel[5]);
or(hex_ones[6], ones_normal_sel[6], ones_error_sel[6]);


// ==================================================
// Sign display
//
// Positive → blank = 1111111
// Negative → minus = 0111111
//
// Only segment g is ON for minus.
// Active low → g = 0
// ==================================================

assign hex_sign[0] = 1'b1;
assign hex_sign[1] = 1'b1;
assign hex_sign[2] = 1'b1;
assign hex_sign[3] = 1'b1;
assign hex_sign[4] = 1'b1;
assign hex_sign[5] = 1'b1;

not(hex_sign[6], sign);

endmodule