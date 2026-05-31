###################################################################

# Created by write_sdc on Thu Nov 29 20:59:30 2018

###################################################################
set sdc_version 1.8

set_units -time ns -resistance kOhm -capacitance pF -voltage V -current mA
set_operating_conditions slow -library slow
set_wire_load_mode top
set_wire_load_model -name tsmc18_wl40 -library slow
set_max_area 0
set_driving_cell -lib_cell INVX2 -library slow -pin Y [get_ports clk]
set_driving_cell -lib_cell INVX2 -library slow -pin Y [get_ports reset]
set_driving_cell -lib_cell INVX2 -library slow -pin Y [get_ports sel]
set_driving_cell -lib_cell INVX2 -library slow -pin Y [get_ports {addr[5]}]
set_driving_cell -lib_cell INVX2 -library slow -pin Y [get_ports {addr[4]}]
set_driving_cell -lib_cell INVX2 -library slow -pin Y [get_ports {addr[3]}]
set_driving_cell -lib_cell INVX2 -library slow -pin Y [get_ports {addr[2]}]
set_driving_cell -lib_cell INVX2 -library slow -pin Y [get_ports {addr[1]}]
set_driving_cell -lib_cell INVX2 -library slow -pin Y [get_ports {addr[0]}]
set_driving_cell -lib_cell INVX2 -library slow -pin Y [get_ports w]
set_driving_cell -lib_cell INVX2 -library slow -pin Y [get_ports update]
set_driving_cell -lib_cell INVX2 -library slow -pin Y [get_ports ready]
set_driving_cell -lib_cell INVX2 -library slow -pin Y [get_ports i]
set_load -pin_load 0.010629 [get_ports o]
set_load -pin_load 0.010629 [get_ports done]
create_clock [get_ports clk]  -period 20  -waveform {0 10}
set_input_delay -clock clk  0.67  [get_ports clk]
set_input_delay -clock clk  0.67  [get_ports reset]
set_input_delay -clock clk  0.67  [get_ports sel]
set_input_delay -clock clk  0.67  [get_ports {addr[5]}]
set_input_delay -clock clk  0.67  [get_ports {addr[4]}]
set_input_delay -clock clk  0.67  [get_ports {addr[3]}]
set_input_delay -clock clk  0.67  [get_ports {addr[2]}]
set_input_delay -clock clk  0.67  [get_ports {addr[1]}]
set_input_delay -clock clk  0.67  [get_ports {addr[0]}]
set_input_delay -clock clk  0.67  [get_ports w]
set_input_delay -clock clk  0.67  [get_ports update]
set_input_delay -clock clk  0.67  [get_ports ready]
set_input_delay -clock clk  0.67  [get_ports i]
set_output_delay -clock clk  0.5  [get_ports o]
set_output_delay -clock clk  0.5  [get_ports done]
