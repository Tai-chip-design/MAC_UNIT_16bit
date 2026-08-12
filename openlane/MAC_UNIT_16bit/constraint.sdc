create_clock [get_ports clk] -name clk -period 10

set_input_delay -clock clk 1.0 [get_ports {a[*] b[*] valid_in clear rst}]
set_output_delay -clock clk 1.0 [get_ports {z[*] valid_out}]

set_clock_uncertainty 0.25 [get_clocks clk]

set_driving_cell -lib_cell sky130_fd_sc_hd__buf_2 [all_inputs]
set_load 0.05 [all_outputs]
