current_design alu_top

create_clock -name virtual_clk -period 10.0

set_input_delay 1.0 -clock virtual_clk [all_inputs]
set_output_delay 1.0 -clock virtual_clk [all_outputs]
