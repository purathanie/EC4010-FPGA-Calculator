`timescale 1ns/1ps

module tb_subtractor_8bit;

reg [7:0] a;
reg [7:0] b;
wire [7:0] diff;
wire cout;

subtractor_8bit DUT(
    .a(a),
    .b(b),
    .diff(diff),
    .cout(cout)
);

initial begin
    $display("8-bit Subtractor Test");
    $display("Time\tA\tB\tDiff\tCout");

    a = 8'd10; b = 8'd3; #10;
    $display("%0t\t%d\t%d\t%d\t%b", $time, a, b, diff, cout);

    a = 8'd20; b = 8'd5; #10;
    $display("%0t\t%d\t%d\t%d\t%b", $time, a, b, diff, cout);

    a = 8'd50; b = 8'd25; #10;
    $display("%0t\t%d\t%d\t%d\t%b", $time, a, b, diff, cout);

    a = 8'd100; b = 8'd40; #10;
    $display("%0t\t%d\t%d\t%d\t%b", $time, a, b, diff, cout);

    a = 8'd25; b = 8'd25; #10;
    $display("%0t\t%d\t%d\t%d\t%b", $time, a, b, diff, cout);

    a = 8'd5; b = 8'd10; #10;
    $display("%0t\t%d\t%d\t%d\t%b", $time, a, b, diff, cout);

    a = 8'd255; b = 8'd1; #10;
    $display("%0t\t%d\t%d\t%d\t%b", $time, a, b, diff, cout);

    $finish;
end

endmodule