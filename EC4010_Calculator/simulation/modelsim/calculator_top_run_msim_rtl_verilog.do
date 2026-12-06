transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vlog -vlog01compat -work work +incdir+C:/Users/hp/Downloads/EC4010_Calculator {C:/Users/hp/Downloads/EC4010_Calculator/full_adder.v}
vlog -vlog01compat -work work +incdir+C:/Users/hp/Downloads/EC4010_Calculator {C:/Users/hp/Downloads/EC4010_Calculator/ripple_adder_8bit.v}
vlog -vlog01compat -work work +incdir+C:/Users/hp/Downloads/EC4010_Calculator {C:/Users/hp/Downloads/EC4010_Calculator/subtractor_8bit.v}
vlog -vlog01compat -work work +incdir+C:/Users/hp/Downloads/EC4010_Calculator {C:/Users/hp/Downloads/EC4010_Calculator/comparator_8bit.v}
vlog -vlog01compat -work work +incdir+C:/Users/hp/Downloads/EC4010_Calculator {C:/Users/hp/Downloads/EC4010_Calculator/switch_encoder.v}
vlog -vlog01compat -work work +incdir+C:/Users/hp/Downloads/EC4010_Calculator {C:/Users/hp/Downloads/EC4010_Calculator/seven_segment_decoder.v}
vlog -vlog01compat -work work +incdir+C:/Users/hp/Downloads/EC4010_Calculator {C:/Users/hp/Downloads/EC4010_Calculator/two_digit_to_binary.v}
vlog -vlog01compat -work work +incdir+C:/Users/hp/Downloads/EC4010_Calculator {C:/Users/hp/Downloads/EC4010_Calculator/register_4bit.v}
vlog -vlog01compat -work work +incdir+C:/Users/hp/Downloads/EC4010_Calculator {C:/Users/hp/Downloads/EC4010_Calculator/state_controller.v}
vlog -vlog01compat -work work +incdir+C:/Users/hp/Downloads/EC4010_Calculator {C:/Users/hp/Downloads/EC4010_Calculator/button_pulse.v}
vlog -vlog01compat -work work +incdir+C:/Users/hp/Downloads/EC4010_Calculator {C:/Users/hp/Downloads/EC4010_Calculator/operation_encoder.v}
vlog -vlog01compat -work work +incdir+C:/Users/hp/Downloads/EC4010_Calculator {C:/Users/hp/Downloads/EC4010_Calculator/input_storage.v}
vlog -vlog01compat -work work +incdir+C:/Users/hp/Downloads/EC4010_Calculator {C:/Users/hp/Downloads/EC4010_Calculator/operand_builder.v}
vlog -vlog01compat -work work +incdir+C:/Users/hp/Downloads/EC4010_Calculator {C:/Users/hp/Downloads/EC4010_Calculator/sign_storage.v}
vlog -vlog01compat -work work +incdir+C:/Users/hp/Downloads/EC4010_Calculator {C:/Users/hp/Downloads/EC4010_Calculator/signed_addsub.v}
vlog -vlog01compat -work work +incdir+C:/Users/hp/Downloads/EC4010_Calculator {C:/Users/hp/Downloads/EC4010_Calculator/range_checker.v}
vlog -vlog01compat -work work +incdir+C:/Users/hp/Downloads/EC4010_Calculator {C:/Users/hp/Downloads/EC4010_Calculator/ripple_adder_16bit.v}
vlog -vlog01compat -work work +incdir+C:/Users/hp/Downloads/EC4010_Calculator {C:/Users/hp/Downloads/EC4010_Calculator/multiplier_8bit.v}
vlog -vlog01compat -work work +incdir+C:/Users/hp/Downloads/EC4010_Calculator {C:/Users/hp/Downloads/EC4010_Calculator/signed_multiplier.v}
vlog -vlog01compat -work work +incdir+C:/Users/hp/Downloads/EC4010_Calculator {C:/Users/hp/Downloads/EC4010_Calculator/divider_8bit.v}
vlog -vlog01compat -work work +incdir+C:/Users/hp/Downloads/EC4010_Calculator {C:/Users/hp/Downloads/EC4010_Calculator/result_selector.v}
vlog -vlog01compat -work work +incdir+C:/Users/hp/Downloads/EC4010_Calculator {C:/Users/hp/Downloads/EC4010_Calculator/arithmetic_core.v}
vlog -vlog01compat -work work +incdir+C:/Users/hp/Downloads/EC4010_Calculator {C:/Users/hp/Downloads/EC4010_Calculator/binary_to_decimal.v}
vlog -vlog01compat -work work +incdir+C:/Users/hp/Downloads/EC4010_Calculator {C:/Users/hp/Downloads/EC4010_Calculator/result_display.v}
vlog -vlog01compat -work work +incdir+C:/Users/hp/Downloads/EC4010_Calculator {C:/Users/hp/Downloads/EC4010_Calculator/input_display.v}
vlog -vlog01compat -work work +incdir+C:/Users/hp/Downloads/EC4010_Calculator {C:/Users/hp/Downloads/EC4010_Calculator/control_logic.v}
vlog -vlog01compat -work work +incdir+C:/Users/hp/Downloads/EC4010_Calculator {C:/Users/hp/Downloads/EC4010_Calculator/input_display_selector.v}
vlog -vlog01compat -work work +incdir+C:/Users/hp/Downloads/EC4010_Calculator {C:/Users/hp/Downloads/EC4010_Calculator/key_debouncer_dual.v}
vlog -vlog01compat -work work +incdir+C:/Users/hp/Downloads/EC4010_Calculator {C:/Users/hp/Downloads/EC4010_Calculator/calculator_top.v}

