module subtractor_8bit(
    input  [7:0] a,
    input  [7:0] b,
    output [7:0] diff,
    output       cout
);

wire [7:0] b_inv;

not(b_inv[0], b[0]);
not(b_inv[1], b[1]);
not(b_inv[2], b[2]);
not(b_inv[3], b[3]);
not(b_inv[4], b[4]);
not(b_inv[5], b[5]);
not(b_inv[6], b[6]);
not(b_inv[7], b[7]);

ripple_adder_8bit SUB_ADDER(
    .a(a),
    .b(b_inv),
    .cin(1'b1),
    .sum(diff),
    .cout(cout)
);

endmodule