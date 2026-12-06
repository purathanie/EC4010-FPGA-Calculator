module multiplier_8bit(
    input  [7:0] a,
    input  [7:0] b,
    output [15:0] product
);

wire [7:0] pp0_core;
wire [7:0] pp1_core;
wire [7:0] pp2_core;
wire [7:0] pp3_core;
wire [7:0] pp4_core;
wire [7:0] pp5_core;
wire [7:0] pp6_core;
wire [7:0] pp7_core;

wire [15:0] pp0;
wire [15:0] pp1;
wire [15:0] pp2;
wire [15:0] pp3;
wire [15:0] pp4;
wire [15:0] pp5;
wire [15:0] pp6;
wire [15:0] pp7;

wire [15:0] s1;
wire [15:0] s2;
wire [15:0] s3;
wire [15:0] s4;
wire [15:0] s5;
wire [15:0] s6;
wire [15:0] s7;

wire c1, c2, c3, c4, c5, c6, c7;


// ==================================================
// Partial Product 0
// a AND b[0]
// ==================================================

and(pp0_core[0], a[0], b[0]);
and(pp0_core[1], a[1], b[0]);
and(pp0_core[2], a[2], b[0]);
and(pp0_core[3], a[3], b[0]);
and(pp0_core[4], a[4], b[0]);
and(pp0_core[5], a[5], b[0]);
and(pp0_core[6], a[6], b[0]);
and(pp0_core[7], a[7], b[0]);

assign pp0 = {8'b00000000, pp0_core};


// ==================================================
// Partial Product 1
// a AND b[1], shifted by 1 through wiring
// ==================================================

and(pp1_core[0], a[0], b[1]);
and(pp1_core[1], a[1], b[1]);
and(pp1_core[2], a[2], b[1]);
and(pp1_core[3], a[3], b[1]);
and(pp1_core[4], a[4], b[1]);
and(pp1_core[5], a[5], b[1]);
and(pp1_core[6], a[6], b[1]);
and(pp1_core[7], a[7], b[1]);

assign pp1 = {7'b0000000, pp1_core, 1'b0};


// ==================================================
// Partial Product 2
// ==================================================

and(pp2_core[0], a[0], b[2]);
and(pp2_core[1], a[1], b[2]);
and(pp2_core[2], a[2], b[2]);
and(pp2_core[3], a[3], b[2]);
and(pp2_core[4], a[4], b[2]);
and(pp2_core[5], a[5], b[2]);
and(pp2_core[6], a[6], b[2]);
and(pp2_core[7], a[7], b[2]);

assign pp2 = {6'b000000, pp2_core, 2'b00};


// ==================================================
// Partial Product 3
// ==================================================

and(pp3_core[0], a[0], b[3]);
and(pp3_core[1], a[1], b[3]);
and(pp3_core[2], a[2], b[3]);
and(pp3_core[3], a[3], b[3]);
and(pp3_core[4], a[4], b[3]);
and(pp3_core[5], a[5], b[3]);
and(pp3_core[6], a[6], b[3]);
and(pp3_core[7], a[7], b[3]);

assign pp3 = {5'b00000, pp3_core, 3'b000};


// ==================================================
// Partial Product 4
// ==================================================

and(pp4_core[0], a[0], b[4]);
and(pp4_core[1], a[1], b[4]);
and(pp4_core[2], a[2], b[4]);
and(pp4_core[3], a[3], b[4]);
and(pp4_core[4], a[4], b[4]);
and(pp4_core[5], a[5], b[4]);
and(pp4_core[6], a[6], b[4]);
and(pp4_core[7], a[7], b[4]);

assign pp4 = {4'b0000, pp4_core, 4'b0000};


// ==================================================
// Partial Product 5
// ==================================================

and(pp5_core[0], a[0], b[5]);
and(pp5_core[1], a[1], b[5]);
and(pp5_core[2], a[2], b[5]);
and(pp5_core[3], a[3], b[5]);
and(pp5_core[4], a[4], b[5]);
and(pp5_core[5], a[5], b[5]);
and(pp5_core[6], a[6], b[5]);
and(pp5_core[7], a[7], b[5]);

assign pp5 = {3'b000, pp5_core, 5'b00000};


// ==================================================
// Partial Product 6
// ==================================================

and(pp6_core[0], a[0], b[6]);
and(pp6_core[1], a[1], b[6]);
and(pp6_core[2], a[2], b[6]);
and(pp6_core[3], a[3], b[6]);
and(pp6_core[4], a[4], b[6]);
and(pp6_core[5], a[5], b[6]);
and(pp6_core[6], a[6], b[6]);
and(pp6_core[7], a[7], b[6]);

assign pp6 = {2'b00, pp6_core, 6'b000000};


// ==================================================
// Partial Product 7
// ==================================================

and(pp7_core[0], a[0], b[7]);
and(pp7_core[1], a[1], b[7]);
and(pp7_core[2], a[2], b[7]);
and(pp7_core[3], a[3], b[7]);
and(pp7_core[4], a[4], b[7]);
and(pp7_core[5], a[5], b[7]);
and(pp7_core[6], a[6], b[7]);
and(pp7_core[7], a[7], b[7]);

assign pp7 = {1'b0, pp7_core, 7'b0000000};


// ==================================================
// Add all partial products
// ==================================================

ripple_adder_16bit ADD1(
    .a(pp0),
    .b(pp1),
    .cin(1'b0),
    .sum(s1),
    .cout(c1)
);

ripple_adder_16bit ADD2(
    .a(s1),
    .b(pp2),
    .cin(1'b0),
    .sum(s2),
    .cout(c2)
);

ripple_adder_16bit ADD3(
    .a(s2),
    .b(pp3),
    .cin(1'b0),
    .sum(s3),
    .cout(c3)
);

ripple_adder_16bit ADD4(
    .a(s3),
    .b(pp4),
    .cin(1'b0),
    .sum(s4),
    .cout(c4)
);

ripple_adder_16bit ADD5(
    .a(s4),
    .b(pp5),
    .cin(1'b0),
    .sum(s5),
    .cout(c5)
);

ripple_adder_16bit ADD6(
    .a(s5),
    .b(pp6),
    .cin(1'b0),
    .sum(s6),
    .cout(c6)
);

ripple_adder_16bit ADD7(
    .a(s6),
    .b(pp7),
    .cin(1'b0),
    .sum(s7),
    .cout(c7)
);

assign product = s7;

endmodule