module key_debouncer_dual(
    input clk,
    input reset,

    input key0_raw,
    input key1_raw,

    output reg key0_level,
    output reg key1_level
);

reg [15:0] sample_counter;

reg [2:0] key0_hist;
reg [2:0] key1_hist;

wire [15:0] counter_next;
wire counter_cout;

wire sample_tick;


// ==================================================
// 16-bit counter increment
// No direct + operator
// ==================================================

ripple_adder_16bit COUNTER_INC(
    .a(sample_counter),
    .b(16'b0000000000000001),
    .cin(1'b0),

    .sum(counter_next),
    .cout(counter_cout)
);


// Counter reaches 65535 approximately every 1.31 ms
// with 50 MHz clock

and(sample_tick,
    sample_counter[0],
    sample_counter[1],
    sample_counter[2],
    sample_counter[3],
    sample_counter[4],
    sample_counter[5],
    sample_counter[6],
    sample_counter[7],
    sample_counter[8],
    sample_counter[9],
    sample_counter[10],
    sample_counter[11],
    sample_counter[12],
    sample_counter[13],
    sample_counter[14],
    sample_counter[15]
);


// ==================================================
// Detect four consecutive HIGH samples
// ==================================================

wire key0_all_high;
wire key1_all_high;

and(key0_all_high,
    key0_hist[2],
    key0_hist[1],
    key0_hist[0],
    key0_raw);

and(key1_all_high,
    key1_hist[2],
    key1_hist[1],
    key1_hist[0],
    key1_raw);


// ==================================================
// Detect four consecutive LOW samples
// ==================================================

wire nk00, nk01, nk02, nk0raw;
wire nk10, nk11, nk12, nk1raw;

wire key0_all_low;
wire key1_all_low;

not(nk00, key0_hist[0]);
not(nk01, key0_hist[1]);
not(nk02, key0_hist[2]);
not(nk0raw, key0_raw);

not(nk10, key1_hist[0]);
not(nk11, key1_hist[1]);
not(nk12, key1_hist[2]);
not(nk1raw, key1_raw);

and(key0_all_low,
    nk00,
    nk01,
    nk02,
    nk0raw);

and(key1_all_low,
    nk10,
    nk11,
    nk12,
    nk1raw);


// ==================================================
// Sampling registers
// ==================================================

always @(posedge clk)
begin

    if (reset)
    begin
        sample_counter <= 16'b0000000000000000;

        key0_hist <= 3'b000;
        key1_hist <= 3'b000;

        key0_level <= 1'b0;
        key1_level <= 1'b0;
    end

    else
    begin

        if (sample_tick)
        begin

            sample_counter <= 16'b0000000000000000;

            key0_hist <= {key0_hist[1:0], key0_raw};
            key1_hist <= {key1_hist[1:0], key1_raw};

            if (key0_all_high)
                key0_level <= 1'b1;

            else if (key0_all_low)
                key0_level <= 1'b0;


            if (key1_all_high)
                key1_level <= 1'b1;

            else if (key1_all_low)
                key1_level <= 1'b0;

        end

        else
        begin
            sample_counter <= counter_next;
        end

    end

end

endmodule