module input_display_selector(
    input  [3:0] a_tens,
    input  [3:0] a_ones,
    input        a_sign,

    input  [3:0] b_tens,
    input  [3:0] b_ones,
    input        b_sign,

    input        state_b_tens,
    input        state_b_ones,
    input        state_result,

    output [3:0] display_tens,
    output [3:0] display_ones,
    output       display_sign
);

wire select_b;
wire select_a;


// --------------------------------------------------
// Show B during B input and result states
// --------------------------------------------------

or(select_b,
   state_b_tens,
   state_b_ones,
   state_result);

not(select_a,
    select_b);


// --------------------------------------------------
// Select tens digit
// --------------------------------------------------

wire [3:0] a_tens_sel;
wire [3:0] b_tens_sel;

and(a_tens_sel[0], a_tens[0], select_a);
and(a_tens_sel[1], a_tens[1], select_a);
and(a_tens_sel[2], a_tens[2], select_a);
and(a_tens_sel[3], a_tens[3], select_a);

and(b_tens_sel[0], b_tens[0], select_b);
and(b_tens_sel[1], b_tens[1], select_b);
and(b_tens_sel[2], b_tens[2], select_b);
and(b_tens_sel[3], b_tens[3], select_b);

or(display_tens[0], a_tens_sel[0], b_tens_sel[0]);
or(display_tens[1], a_tens_sel[1], b_tens_sel[1]);
or(display_tens[2], a_tens_sel[2], b_tens_sel[2]);
or(display_tens[3], a_tens_sel[3], b_tens_sel[3]);


// --------------------------------------------------
// Select ones digit
// --------------------------------------------------

wire [3:0] a_ones_sel;
wire [3:0] b_ones_sel;

and(a_ones_sel[0], a_ones[0], select_a);
and(a_ones_sel[1], a_ones[1], select_a);
and(a_ones_sel[2], a_ones[2], select_a);
and(a_ones_sel[3], a_ones[3], select_a);

and(b_ones_sel[0], b_ones[0], select_b);
and(b_ones_sel[1], b_ones[1], select_b);
and(b_ones_sel[2], b_ones[2], select_b);
and(b_ones_sel[3], b_ones[3], select_b);

or(display_ones[0], a_ones_sel[0], b_ones_sel[0]);
or(display_ones[1], a_ones_sel[1], b_ones_sel[1]);
or(display_ones[2], a_ones_sel[2], b_ones_sel[2]);
or(display_ones[3], a_ones_sel[3], b_ones_sel[3]);


// --------------------------------------------------
// Select sign
// --------------------------------------------------

wire a_sign_sel;
wire b_sign_sel;

and(a_sign_sel,
    a_sign,
    select_a);

and(b_sign_sel,
    b_sign,
    select_b);

or(display_sign,
   a_sign_sel,
   b_sign_sel);

endmodule