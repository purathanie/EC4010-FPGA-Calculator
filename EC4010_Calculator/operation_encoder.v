module operation_encoder(
    input  [3:0] sw,
    output [1:0] operation,
    output       valid
);

or(operation[1],
   sw[2], sw[3]);

or(operation[0],
   sw[1], sw[3]);

or(valid,
   sw[0], sw[1], sw[2], sw[3]);

endmodule