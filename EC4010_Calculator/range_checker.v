module range_checker(
    input  [7:0] magnitude,
    output       out_of_range
);

wire greater;
wire equal;
wire less;


// 99 decimal = 01100011 binary

comparator_8bit RANGE_CMP(
    .a(magnitude),
    .b(8'b01100011),

    .greater(greater),
    .equal(equal),
    .less(less)
);


// magnitude > 99 means error

assign out_of_range = greater;

endmodule