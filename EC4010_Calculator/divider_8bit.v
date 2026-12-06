module divider_8bit(
    input        clk,
    input        reset,
    input        start,

    input  [7:0] dividend,
    input  [7:0] divisor,

    input        dividend_sign,
    input        divisor_sign,

    output [7:0] quotient,
    output       result_sign,

    output reg   divide_by_zero,
    output       done
);

reg [7:0] remainder_reg;
reg [7:0] quotient_reg;

reg [1:0] state;


// ---------------------------------------
// State encoding
//
// 00 = IDLE
// 01 = CALCULATE
// 10 = DONE
// ---------------------------------------

wire n_state1;
wire n_state0;

wire state_idle;
wire state_calc;
wire state_done;

not(n_state1, state[1]);
not(n_state0, state[0]);

and(state_idle,
    n_state1,
    n_state0);

and(state_calc,
    n_state1,
    state[0]);

and(state_done,
    state[1],
    n_state0);


// ---------------------------------------
// Detect divisor = 0
// ---------------------------------------

wire divisor_nonzero;
wire divisor_zero;

or(divisor_nonzero,
   divisor[0],
   divisor[1],
   divisor[2],
   divisor[3],
   divisor[4],
   divisor[5],
   divisor[6],
   divisor[7]);

not(divisor_zero,
    divisor_nonzero);


// ---------------------------------------
// Compare remainder with divisor
// ---------------------------------------

wire greater;
wire equal;
wire less;

wire remainder_ge_divisor;

comparator_8bit DIV_CMP(
    .a(remainder_reg),
    .b(divisor),

    .greater(greater),
    .equal(equal),
    .less(less)
);

or(remainder_ge_divisor,
   greater,
   equal);


// ---------------------------------------
// remainder - divisor
// ---------------------------------------

wire [7:0] remainder_minus_divisor;
wire sub_cout;

subtractor_8bit DIV_SUB(
    .a(remainder_reg),
    .b(divisor),

    .diff(remainder_minus_divisor),
    .cout(sub_cout)
);


// ---------------------------------------
// quotient + 1
// No direct + operator used
// ---------------------------------------

wire [7:0] quotient_plus_one;
wire increment_cout;

ripple_adder_8bit INC_QUOTIENT(
    .a(quotient_reg),
    .b(8'b00000001),
    .cin(1'b0),

    .sum(quotient_plus_one),
    .cout(increment_cout)
);


// ---------------------------------------
// Sequential division controller
// ---------------------------------------

always @(posedge clk)
begin

    if (reset)
    begin
        state          <= 2'b00;
        remainder_reg  <= 8'b00000000;
        quotient_reg   <= 8'b00000000;
        divide_by_zero <= 1'b0;
    end

    else
    begin

        // -------------------------------
        // IDLE
        // -------------------------------

        if (state_idle)
        begin

            if (start)
            begin

                remainder_reg <= dividend;
                quotient_reg  <= 8'b00000000;

                if (divisor_zero)
                begin
                    divide_by_zero <= 1'b1;
                    state <= 2'b10;
                end

                else
                begin
                    divide_by_zero <= 1'b0;
                    state <= 2'b01;
                end

            end

        end


        // -------------------------------
        // CALCULATE
        // -------------------------------

        else if (state_calc)
        begin

            if (remainder_ge_divisor)
            begin

                remainder_reg <= remainder_minus_divisor;
                quotient_reg  <= quotient_plus_one;

            end

            else
            begin

                state <= 2'b10;

            end

        end


        // -------------------------------
        // DONE
        // -------------------------------

        else if (state_done)
        begin

            if (!start)
                state <= 2'b00;

        end

    end

end


// ---------------------------------------
// Output quotient
// ---------------------------------------

assign quotient = quotient_reg;


// ---------------------------------------
// Done output
// ---------------------------------------

assign done = state_done;


// ---------------------------------------
// Signed result
// ---------------------------------------

wire raw_sign;
wire quotient_nonzero;

xor(raw_sign,
    dividend_sign,
    divisor_sign);

or(quotient_nonzero,
   quotient_reg[0],
   quotient_reg[1],
   quotient_reg[2],
   quotient_reg[3],
   quotient_reg[4],
   quotient_reg[5],
   quotient_reg[6],
   quotient_reg[7]);

and(result_sign,
    raw_sign,
    quotient_nonzero);

endmodule