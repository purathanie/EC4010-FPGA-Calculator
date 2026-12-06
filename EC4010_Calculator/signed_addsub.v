module signed_addsub(
    input  [7:0] a_value,
    input  [7:0] b_value,

    input        a_sign,
    input        b_sign,

    input        sub_mode,

    output [7:0] result_mag,
    output       result_sign
);

wire b_eff_sign;

wire same_sign;
wire diff_sign;

wire greater;
wire equal;
wire less;

wire [7:0] sum_mag;
wire [7:0] a_minus_b;
wire [7:0] b_minus_a;

wire carry_sum;
wire carry_ab;
wire carry_ba;

wire [7:0] sel_sum;
wire [7:0] sel_ab;
wire [7:0] sel_ba;

wire sign_same;
wire sign_ab;
wire sign_ba;

wire sign_raw;
wire result_nonzero;


// ---------------------------------------
// For subtraction:
// A - B = A + (-B)
//
// Therefore flip B sign in subtraction
// ---------------------------------------

xor(b_eff_sign,
    b_sign,
    sub_mode);


// ---------------------------------------
// Compare effective signs
// ---------------------------------------

xnor(same_sign,
     a_sign,
     b_eff_sign);

xor(diff_sign,
    a_sign,
    b_eff_sign);


// ---------------------------------------
// Magnitude comparator
// ---------------------------------------

comparator_8bit CMP(
    .a(a_value),
    .b(b_value),

    .greater(greater),
    .equal(equal),
    .less(less)
);


// ---------------------------------------
// Magnitude addition
// ---------------------------------------

ripple_adder_8bit ADD_MAG(
    .a(a_value),
    .b(b_value),
    .cin(1'b0),

    .sum(sum_mag),
    .cout(carry_sum)
);


// ---------------------------------------
// A magnitude - B magnitude
// ---------------------------------------

subtractor_8bit SUB_AB(
    .a(a_value),
    .b(b_value),

    .diff(a_minus_b),
    .cout(carry_ab)
);


// ---------------------------------------
// B magnitude - A magnitude
// ---------------------------------------

subtractor_8bit SUB_BA(
    .a(b_value),
    .b(a_value),

    .diff(b_minus_a),
    .cout(carry_ba)
);


// ---------------------------------------
// Select magnitude result
// ---------------------------------------

and(sel_sum[0], sum_mag[0], same_sign);
and(sel_sum[1], sum_mag[1], same_sign);
and(sel_sum[2], sum_mag[2], same_sign);
and(sel_sum[3], sum_mag[3], same_sign);
and(sel_sum[4], sum_mag[4], same_sign);
and(sel_sum[5], sum_mag[5], same_sign);
and(sel_sum[6], sum_mag[6], same_sign);
and(sel_sum[7], sum_mag[7], same_sign);


and(sel_ab[0], a_minus_b[0], diff_sign, greater);
and(sel_ab[1], a_minus_b[1], diff_sign, greater);
and(sel_ab[2], a_minus_b[2], diff_sign, greater);
and(sel_ab[3], a_minus_b[3], diff_sign, greater);
and(sel_ab[4], a_minus_b[4], diff_sign, greater);
and(sel_ab[5], a_minus_b[5], diff_sign, greater);
and(sel_ab[6], a_minus_b[6], diff_sign, greater);
and(sel_ab[7], a_minus_b[7], diff_sign, greater);


and(sel_ba[0], b_minus_a[0], diff_sign, less);
and(sel_ba[1], b_minus_a[1], diff_sign, less);
and(sel_ba[2], b_minus_a[2], diff_sign, less);
and(sel_ba[3], b_minus_a[3], diff_sign, less);
and(sel_ba[4], b_minus_a[4], diff_sign, less);
and(sel_ba[5], b_minus_a[5], diff_sign, less);
and(sel_ba[6], b_minus_a[6], diff_sign, less);
and(sel_ba[7], b_minus_a[7], diff_sign, less);


or(result_mag[0], sel_sum[0], sel_ab[0], sel_ba[0]);
or(result_mag[1], sel_sum[1], sel_ab[1], sel_ba[1]);
or(result_mag[2], sel_sum[2], sel_ab[2], sel_ba[2]);
or(result_mag[3], sel_sum[3], sel_ab[3], sel_ba[3]);
or(result_mag[4], sel_sum[4], sel_ab[4], sel_ba[4]);
or(result_mag[5], sel_sum[5], sel_ab[5], sel_ba[5]);
or(result_mag[6], sel_sum[6], sel_ab[6], sel_ba[6]);
or(result_mag[7], sel_sum[7], sel_ab[7], sel_ba[7]);


// ---------------------------------------
// Determine result sign
// ---------------------------------------

// Same signs:
// result uses A sign

and(sign_same,
    same_sign,
    a_sign);


// Different signs and A magnitude > B magnitude

and(sign_ab,
    diff_sign,
    greater,
    a_sign);


// Different signs and B magnitude > A magnitude

and(sign_ba,
    diff_sign,
    less,
    b_eff_sign);


or(sign_raw,
   sign_same,
   sign_ab,
   sign_ba);


// ---------------------------------------
// Prevent negative zero
// ---------------------------------------

or(result_nonzero,
   result_mag[0],
   result_mag[1],
   result_mag[2],
   result_mag[3],
   result_mag[4],
   result_mag[5],
   result_mag[6],
   result_mag[7]);

and(result_sign,
    sign_raw,
    result_nonzero);

endmodule