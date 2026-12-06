module signed_multiplier(
    input  [7:0] a_value,
    input  [7:0] b_value,

    input        a_sign,
    input        b_sign,

    output [7:0] result_mag,
    output       result_sign,
    output       out_of_range
);

wire [15:0] product;

wire high_nonzero;
wire low_greater;
wire low_equal;
wire low_less;

wire raw_sign;
wire product_nonzero;


// ---------------------------------------
// 8-bit x 8-bit hardware multiplier
// ---------------------------------------

multiplier_8bit MULT(
    .a(a_value),
    .b(b_value),
    .product(product)
);


// ---------------------------------------
// Lower 8 bits become magnitude
// only meaningful when product <= 99
// ---------------------------------------

assign result_mag = product[7:0];


// ---------------------------------------
// Check whether upper 8 bits are non-zero
// ---------------------------------------

or(high_nonzero,
   product[8],
   product[9],
   product[10],
   product[11],
   product[12],
   product[13],
   product[14],
   product[15]);


// ---------------------------------------
// Compare lower byte with decimal 99
// ---------------------------------------

comparator_8bit RANGE_LOW(
    .a(product[7:0]),
    .b(8'b01100011),

    .greater(low_greater),
    .equal(low_equal),
    .less(low_less)
);


// ---------------------------------------
// Product is out of range if:
// upper byte != 0
// OR
// lower byte > 99
// ---------------------------------------

or(out_of_range,
   high_nonzero,
   low_greater);


// ---------------------------------------
// Result sign
// ---------------------------------------

xor(raw_sign,
    a_sign,
    b_sign);


// ---------------------------------------
// Avoid negative zero
// ---------------------------------------

or(product_nonzero,
   product[0],
   product[1],
   product[2],
   product[3],
   product[4],
   product[5],
   product[6],
   product[7],
   product[8],
   product[9],
   product[10],
   product[11],
   product[12],
   product[13],
   product[14],
   product[15]);

and(result_sign,
    raw_sign,
    product_nonzero);

endmodule