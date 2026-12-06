`timescale 1ns/1ps

module tb_seven_segment_decoder;

reg [3:0] digit;
wire [6:0] seg;

seven_segment_decoder DUT(
    .digit(digit),
    .seg(seg)
);

initial begin
    $display("7-Segment Decoder Test");
    $display("Time\tDigit\tSeg");

    digit = 4'd0; #10;
    $display("%0t\t%d\t%b", $time, digit, seg);

    digit = 4'd1; #10;
    $display("%0t\t%d\t%b", $time, digit, seg);

    digit = 4'd2; #10;
    $display("%0t\t%d\t%b", $time, digit, seg);

    digit = 4'd3; #10;
    $display("%0t\t%d\t%b", $time, digit, seg);

    digit = 4'd4; #10;
    $display("%0t\t%d\t%b", $time, digit, seg);

    digit = 4'd5; #10;
    $display("%0t\t%d\t%b", $time, digit, seg);

    digit = 4'd6; #10;
    $display("%0t\t%d\t%b", $time, digit, seg);

    digit = 4'd7; #10;
    $display("%0t\t%d\t%b", $time, digit, seg);

    digit = 4'd8; #10;
    $display("%0t\t%d\t%b", $time, digit, seg);

    digit = 4'd9; #10;
    $display("%0t\t%d\t%b", $time, digit, seg);

    $finish;
end

endmodule