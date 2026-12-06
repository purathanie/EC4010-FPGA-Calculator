module button_pulse(
    input  clk,
    input  reset,
    input  button,
    output pulse
);

reg button_d;

wire n_button_d;

not(n_button_d, button_d);

and(pulse, button, n_button_d);

always @(posedge clk)
begin
    if (reset)
        button_d <= 1'b0;
    else
        button_d <= button;
end

endmodule