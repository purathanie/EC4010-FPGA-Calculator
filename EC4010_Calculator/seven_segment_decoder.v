module seven_segment_decoder(
    input  [3:0] digit,
    output [6:0] seg
);

wire n3, n2, n1, n0;

wire d0, d1, d2, d3, d4;
wire d5, d6, d7, d8, d9;

wire a_on, b_on, c_on, d_on;
wire e_on, f_on, g_on;


// --------------------------------
// Invert BCD input bits
// --------------------------------

not(n3, digit[3]);
not(n2, digit[2]);
not(n1, digit[1]);
not(n0, digit[0]);


// --------------------------------
// Detect decimal digit 0
// --------------------------------

and(d0,
    n3, n2, n1, n0);


// Decimal 1

and(d1,
    n3, n2, n1, digit[0]);


// Decimal 2

and(d2,
    n3, n2, digit[1], n0);


// Decimal 3

and(d3,
    n3, n2, digit[1], digit[0]);


// Decimal 4

and(d4,
    n3, digit[2], n1, n0);


// Decimal 5

and(d5,
    n3, digit[2], n1, digit[0]);


// Decimal 6

and(d6,
    n3, digit[2], digit[1], n0);


// Decimal 7

and(d7,
    n3, digit[2], digit[1], digit[0]);


// Decimal 8

and(d8,
    digit[3], n2, n1, n0);


// Decimal 9

and(d9,
    digit[3], n2, n1, digit[0]);


// --------------------------------
// Segment A
// ON for 0,2,3,5,6,7,8,9
// --------------------------------

or(a_on,
   d0, d2, d3, d5,
   d6, d7, d8, d9);


// --------------------------------
// Segment B
// ON for 0,1,2,3,4,7,8,9
// --------------------------------

or(b_on,
   d0, d1, d2, d3,
   d4, d7, d8, d9);


// --------------------------------
// Segment C
// ON for 0,1,3,4,5,6,7,8,9
// --------------------------------

or(c_on,
   d0, d1, d3, d4, d5,
   d6, d7, d8, d9);


// --------------------------------
// Segment D
// ON for 0,2,3,5,6,8,9
// --------------------------------

or(d_on,
   d0, d2, d3, d5,
   d6, d8, d9);


// --------------------------------
// Segment E
// ON for 0,2,6,8
// --------------------------------

or(e_on,
   d0, d2, d6, d8);


// --------------------------------
// Segment F
// ON for 0,4,5,6,8,9
// --------------------------------

or(f_on,
   d0, d4, d5,
   d6, d8, d9);


// --------------------------------
// Segment G
// ON for 2,3,4,5,6,8,9
// --------------------------------

or(g_on,
   d2, d3, d4, d5,
   d6, d8, d9);


// --------------------------------
// DE10-Lite is active LOW
// --------------------------------

not(seg[0], a_on);
not(seg[1], b_on);
not(seg[2], c_on);
not(seg[3], d_on);
not(seg[4], e_on);
not(seg[5], f_on);
not(seg[6], g_on);

endmodule