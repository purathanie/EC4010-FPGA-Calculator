module comparator_8bit(
    input  [7:0] a,
    input  [7:0] b,
    output       greater,
    output       equal,
    output       less
);

wire e7, e6, e5, e4, e3, e2, e1, e0;

wire na7, na6, na5, na4, na3, na2, na1, na0;
wire nb7, nb6, nb5, nb4, nb3, nb2, nb1, nb0;

wire g7, g6, g5, g4, g3, g2, g1, g0;
wire l7, l6, l5, l4, l3, l2, l1, l0;


// ----------------------------
// Equality check for each bit
// ----------------------------

xnor(e7, a[7], b[7]);
xnor(e6, a[6], b[6]);
xnor(e5, a[5], b[5]);
xnor(e4, a[4], b[4]);
xnor(e3, a[3], b[3]);
xnor(e2, a[2], b[2]);
xnor(e1, a[1], b[1]);
xnor(e0, a[0], b[0]);


// ----------------------------
// Inverted A bits
// ----------------------------

not(na7, a[7]);
not(na6, a[6]);
not(na5, a[5]);
not(na4, a[4]);
not(na3, a[3]);
not(na2, a[2]);
not(na1, a[1]);
not(na0, a[0]);


// ----------------------------
// Inverted B bits
// ----------------------------

not(nb7, b[7]);
not(nb6, b[6]);
not(nb5, b[5]);
not(nb4, b[4]);
not(nb3, b[3]);
not(nb2, b[2]);
not(nb1, b[1]);
not(nb0, b[0]);


// ----------------------------
// A > B logic
// ----------------------------

and(g7, a[7], nb7);

and(g6,
    e7,
    a[6], nb6);

and(g5,
    e7, e6,
    a[5], nb5);

and(g4,
    e7, e6, e5,
    a[4], nb4);

and(g3,
    e7, e6, e5, e4,
    a[3], nb3);

and(g2,
    e7, e6, e5, e4, e3,
    a[2], nb2);

and(g1,
    e7, e6, e5, e4, e3, e2,
    a[1], nb1);

and(g0,
    e7, e6, e5, e4, e3, e2, e1,
    a[0], nb0);

or(greater,
   g7, g6, g5, g4,
   g3, g2, g1, g0);


// ----------------------------
// A < B logic
// ----------------------------

and(l7, na7, b[7]);

and(l6,
    e7,
    na6, b[6]);

and(l5,
    e7, e6,
    na5, b[5]);

and(l4,
    e7, e6, e5,
    na4, b[4]);

and(l3,
    e7, e6, e5, e4,
    na3, b[3]);

and(l2,
    e7, e6, e5, e4, e3,
    na2, b[2]);

and(l1,
    e7, e6, e5, e4, e3, e2,
    na1, b[1]);

and(l0,
    e7, e6, e5, e4, e3, e2, e1,
    na0, b[0]);

or(less,
   l7, l6, l5, l4,
   l3, l2, l1, l0);


// ----------------------------
// A == B
// ----------------------------

and(equal,
    e7, e6, e5, e4,
    e3, e2, e1, e0);

endmodule