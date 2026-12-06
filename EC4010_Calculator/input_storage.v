module input_storage(
    input        clk,
    input        reset,

    input  [3:0] digit_in,
    input  [1:0] operation_in,

    input        load_a_tens,
    input        load_a_ones,
    input        load_operation,
    input        load_b_tens,
    input        load_b_ones,

    output [3:0] a_tens,
    output [3:0] a_ones,
    output [1:0] operation,
    output [3:0] b_tens,
    output [3:0] b_ones
);

reg [1:0] operation_reg;


// A tens register

register_4bit REG_A_TENS(
    .clk(clk),
    .reset(reset),
    .load(load_a_tens),
    .d(digit_in),
    .q(a_tens)
);


// A ones register

register_4bit REG_A_ONES(
    .clk(clk),
    .reset(reset),
    .load(load_a_ones),
    .d(digit_in),
    .q(a_ones)
);


// B tens register

register_4bit REG_B_TENS(
    .clk(clk),
    .reset(reset),
    .load(load_b_tens),
    .d(digit_in),
    .q(b_tens)
);


// B ones register

register_4bit REG_B_ONES(
    .clk(clk),
    .reset(reset),
    .load(load_b_ones),
    .d(digit_in),
    .q(b_ones)
);


// Operation register

always @(posedge clk)
begin

    if (reset)
        operation_reg <= 2'b00;

    else if (load_operation)
        operation_reg <= operation_in;

end

assign operation = operation_reg;

endmodule