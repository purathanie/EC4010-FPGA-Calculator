module result_selector(
    input  [1:0] operation,

    input  [7:0] add_mag,
    input        add_sign,
    input        add_error,

    input  [7:0] sub_mag,
    input        sub_sign,
    input        sub_error,

    input  [7:0] mul_mag,
    input        mul_sign,
    input        mul_error,

    input  [7:0] div_mag,
    input        div_sign,
    input        div_error,

    output [7:0] result_mag,
    output       result_sign,
    output       result_error
);

wire n_op1;
wire n_op0;

wire sel_add;
wire sel_sub;
wire sel_mul;
wire sel_div;

wire [7:0] add_sel;
wire [7:0] sub_sel;
wire [7:0] mul_sel;
wire [7:0] div_sel;

wire add_sign_sel;
wire sub_sign_sel;
wire mul_sign_sel;
wire div_sign_sel;

wire add_error_sel;
wire sub_error_sel;
wire mul_error_sel;
wire div_error_sel;


// ---------------------------------------
// Invert operation bits
// ---------------------------------------

not(n_op1, operation[1]);
not(n_op0, operation[0]);


// ---------------------------------------
// Decode operation
// 00 ADD
// 01 SUB
// 10 MUL
// 11 DIV
// ---------------------------------------

and(sel_add, n_op1, n_op0);
and(sel_sub, n_op1, operation[0]);
and(sel_mul, operation[1], n_op0);
and(sel_div, operation[1], operation[0]);


// ---------------------------------------
// Select magnitude
// ---------------------------------------

and(add_sel[0], add_mag[0], sel_add);
and(add_sel[1], add_mag[1], sel_add);
and(add_sel[2], add_mag[2], sel_add);
and(add_sel[3], add_mag[3], sel_add);
and(add_sel[4], add_mag[4], sel_add);
and(add_sel[5], add_mag[5], sel_add);
and(add_sel[6], add_mag[6], sel_add);
and(add_sel[7], add_mag[7], sel_add);

and(sub_sel[0], sub_mag[0], sel_sub);
and(sub_sel[1], sub_mag[1], sel_sub);
and(sub_sel[2], sub_mag[2], sel_sub);
and(sub_sel[3], sub_mag[3], sel_sub);
and(sub_sel[4], sub_mag[4], sel_sub);
and(sub_sel[5], sub_mag[5], sel_sub);
and(sub_sel[6], sub_mag[6], sel_sub);
and(sub_sel[7], sub_mag[7], sel_sub);

and(mul_sel[0], mul_mag[0], sel_mul);
and(mul_sel[1], mul_mag[1], sel_mul);
and(mul_sel[2], mul_mag[2], sel_mul);
and(mul_sel[3], mul_mag[3], sel_mul);
and(mul_sel[4], mul_mag[4], sel_mul);
and(mul_sel[5], mul_mag[5], sel_mul);
and(mul_sel[6], mul_mag[6], sel_mul);
and(mul_sel[7], mul_mag[7], sel_mul);

and(div_sel[0], div_mag[0], sel_div);
and(div_sel[1], div_mag[1], sel_div);
and(div_sel[2], div_mag[2], sel_div);
and(div_sel[3], div_mag[3], sel_div);
and(div_sel[4], div_mag[4], sel_div);
and(div_sel[5], div_mag[5], sel_div);
and(div_sel[6], div_mag[6], sel_div);
and(div_sel[7], div_mag[7], sel_div);


// ---------------------------------------
// OR selected magnitude
// ---------------------------------------

or(result_mag[0],
   add_sel[0], sub_sel[0], mul_sel[0], div_sel[0]);

or(result_mag[1],
   add_sel[1], sub_sel[1], mul_sel[1], div_sel[1]);

or(result_mag[2],
   add_sel[2], sub_sel[2], mul_sel[2], div_sel[2]);

or(result_mag[3],
   add_sel[3], sub_sel[3], mul_sel[3], div_sel[3]);

or(result_mag[4],
   add_sel[4], sub_sel[4], mul_sel[4], div_sel[4]);

or(result_mag[5],
   add_sel[5], sub_sel[5], mul_sel[5], div_sel[5]);

or(result_mag[6],
   add_sel[6], sub_sel[6], mul_sel[6], div_sel[6]);

or(result_mag[7],
   add_sel[7], sub_sel[7], mul_sel[7], div_sel[7]);


// ---------------------------------------
// Select sign
// ---------------------------------------

and(add_sign_sel, add_sign, sel_add);
and(sub_sign_sel, sub_sign, sel_sub);
and(mul_sign_sel, mul_sign, sel_mul);
and(div_sign_sel, div_sign, sel_div);

or(result_sign,
   add_sign_sel,
   sub_sign_sel,
   mul_sign_sel,
   div_sign_sel);


// ---------------------------------------
// Select error
// ---------------------------------------

and(add_error_sel, add_error, sel_add);
and(sub_error_sel, sub_error, sel_sub);
and(mul_error_sel, mul_error, sel_mul);
and(div_error_sel, div_error, sel_div);

or(result_error,
   add_error_sel,
   sub_error_sel,
   mul_error_sel,
   div_error_sel);

endmodule