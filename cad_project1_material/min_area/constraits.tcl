gui_start
analyze -library WORK -format verilog {/home/icic/synthesis/micro/tiny_tate_bilinear_pairing/source/Verilog/tiny.v /home/icic/synthesis/micro/tiny_tate_bilinear_pairing/source/Verilog/rom.v /home/icic/synthesis/micro/tiny_tate_bilinear_pairing/source/Verilog/ram.v /home/icic/synthesis/micro/tiny_tate_bilinear_pairing/source/Verilog/pe.v /home/icic/synthesis/micro/tiny_tate_bilinear_pairing/source/Verilog/pairing.v /home/icic/synthesis/micro/tiny_tate_bilinear_pairing/source/Verilog/fsm.v /home/icic/synthesis/micro/tiny_tate_bilinear_pairing/source/Verilog/cubic.v /home/icic/synthesis/micro/tiny_tate_bilinear_pairing/source/Verilog/const.v}
elaborate pairing -architecture verilog -library DEFAULT
create_clock -name "CLK_0" -period 20 -waveform { 0 10  }  { clk  }
set_dont_touch_network  [ find clock CLK_0 ]
create_clock -name "clk" -period 20 -waveform { 0.000 10.000  }  { clk  }
set_dont_touch_network  [ find clock clk ]
set_dont_touch reset
set_driving_cell -library slow -lib_cell INVX2 -pin Y [all_inputs]
set load [load_of slow/BUFX8/A]
set_load $load [all_outputs]
set_input_delay 0.67 [all_inputs] -clock clk
set_output_delay 0.5 [all_outputs] -clock clk
set_max_area 0
set_operating_condition -library slow slow
set_wire_load_model -name tsmc18_wl40 -library slow
set_wire_load_mode top