gui_start
analyze -library WORK -format verilog {/home/icic/synthesis/micro/tiny_tate_bilinear_pairing_freq/source/Verilog/tiny.v /home/icic/synthesis/micro/tiny_tate_bilinear_pairing_freq/source/Verilog/rom.v /home/icic/synthesis/micro/tiny_tate_bilinear_pairing_freq/source/Verilog/ram.v /home/icic/synthesis/micro/tiny_tate_bilinear_pairing_freq/source/Verilog/pe.v /home/icic/synthesis/micro/tiny_tate_bilinear_pairing_freq/source/Verilog/pairing.v /home/icic/synthesis/micro/tiny_tate_bilinear_pairing_freq/source/Verilog/fsm.v /home/icic/synthesis/micro/tiny_tate_bilinear_pairing_freq/source/Verilog/cubic.v /home/icic/synthesis/micro/tiny_tate_bilinear_pairing_freq/source/Verilog/const.v}
elaborate pairing -architecture verilog -library WORK
create_clock -name "clk" -period 10 -waveform { 0 5  }  { clk  }
set_dont_touch_network  [ find clock clk ]
set_dont_touch reset
set_driving_cell -library slow -lib_cell INVX2 -pin Y [all_inputs]
set load [load_of slow/BUFX8/A]
set_load $load [all_outputs]
set_input_delay 0.67 [all_inputs] -clock clk
set_output_delay 0.5 [all_outputs] -clock clk
set_operating_condition -library slow slow
set_wire_load_model -name tsmc18_wl40 -library slow
set_wire_load_mode top