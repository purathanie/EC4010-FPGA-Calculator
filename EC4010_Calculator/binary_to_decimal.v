module binary_to_decimal(
    input  [7:0] magnitude,

    output [3:0] tens,
    output [3:0] ones
);

// --------------------------------------------------
// Comparator outputs
// --------------------------------------------------

wire g10, e10, l10;
wire g20, e20, l20;
wire g30, e30, l30;
wire g40, e40, l40;
wire g50, e50, l50;
wire g60, e60, l60;
wire g70, e70, l70;
wire g80, e80, l80;
wire g90, e90, l90;

wire ge10, ge20, ge30, ge40, ge50;
wire ge60, ge70, ge80, ge90;

wire nge10, nge20, nge30, nge40, nge50;
wire nge60, nge70, nge80, nge90;


// --------------------------------------------------
// One-hot tens detectors
// --------------------------------------------------

wire t0, t1, t2, t3, t4;
wire t5, t6, t7, t8, t9;


// --------------------------------------------------
// Decimal threshold comparators
// --------------------------------------------------

comparator_8bit CMP10(
    .a(magnitude),
    .b(8'b00001010),
    .greater(g10),
    .equal(e10),
    .less(l10)
);

comparator_8bit CMP20(
    .a(magnitude),
    .b(8'b00010100),
    .greater(g20),
    .equal(e20),
    .less(l20)
);

comparator_8bit CMP30(
    .a(magnitude),
    .b(8'b00011110),
    .greater(g30),
    .equal(e30),
    .less(l30)
);

comparator_8bit CMP40(
    .a(magnitude),
    .b(8'b00101000),
    .greater(g40),
    .equal(e40),
    .less(l40)
);

comparator_8bit CMP50(
    .a(magnitude),
    .b(8'b00110010),
    .greater(g50),
    .equal(e50),
    .less(l50)
);

comparator_8bit CMP60(
    .a(magnitude),
    .b(8'b00111100),
    .greater(g60),
    .equal(e60),
    .less(l60)
);

comparator_8bit CMP70(
    .a(magnitude),
    .b(8'b01000110),
    .greater(g70),
    .equal(e70),
    .less(l70)
);

comparator_8bit CMP80(
    .a(magnitude),
    .b(8'b01010000),
    .greater(g80),
    .equal(e80),
    .less(l80)
);

comparator_8bit CMP90(
    .a(magnitude),
    .b(8'b01011010),
    .greater(g90),
    .equal(e90),
    .less(l90)
);


// --------------------------------------------------
// magnitude >= threshold
// --------------------------------------------------

or(ge10, g10, e10);
or(ge20, g20, e20);
or(ge30, g30, e30);
or(ge40, g40, e40);
or(ge50, g50, e50);
or(ge60, g60, e60);
or(ge70, g70, e70);
or(ge80, g80, e80);
or(ge90, g90, e90);


// --------------------------------------------------
// Invert threshold signals
// --------------------------------------------------

not(nge10, ge10);
not(nge20, ge20);
not(nge30, ge30);
not(nge40, ge40);
not(nge50, ge50);
not(nge60, ge60);
not(nge70, ge70);
not(nge80, ge80);
not(nge90, ge90);


// --------------------------------------------------
// Detect tens digit
// --------------------------------------------------

assign t0 = nge10;

and(t1, ge10, nge20);
and(t2, ge20, nge30);
and(t3, ge30, nge40);
and(t4, ge40, nge50);
and(t5, ge50, nge60);
and(t6, ge60, nge70);
and(t7, ge70, nge80);
and(t8, ge80, nge90);

assign t9 = ge90;


// --------------------------------------------------
// Encode one-hot tens into 4-bit binary
// --------------------------------------------------

or(tens[3],
   t8, t9);

or(tens[2],
   t4, t5, t6, t7);

or(tens[1],
   t2, t3, t6, t7);

or(tens[0],
   t1, t3, t5, t7, t9);


// --------------------------------------------------
// Calculate tens × 10
//
// 10x = 8x + 2x
// --------------------------------------------------

wire [7:0] tens_x8;
wire [7:0] tens_x2;
wire [7:0] tens_x10;

wire carry_x10;

assign tens_x8 = {1'b0, tens, 3'b000};
assign tens_x2 = {3'b000, tens, 1'b0};

ripple_adder_8bit MAKE_X10(
    .a(tens_x8),
    .b(tens_x2),
    .cin(1'b0),

    .sum(tens_x10),
    .cout(carry_x10)
);


// --------------------------------------------------
// Ones = magnitude - tens × 10
// --------------------------------------------------

wire [7:0] remainder;
wire sub_cout;

subtractor_8bit GET_ONES(
    .a(magnitude),
    .b(tens_x10),

    .diff(remainder),
    .cout(sub_cout)
);


// Ones is always 0 to 9
assign ones = remainder[3:0];

endmodule