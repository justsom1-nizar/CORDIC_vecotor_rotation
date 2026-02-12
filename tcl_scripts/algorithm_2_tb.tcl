proc AddWaves {} {
	;#Add waves we're interested in to the Wave window
    add wave -radix hex -position end sim:/algorithm_2_tb/clk

    add wave -radix hex -position end sim:/algorithm_2_tb/x_in
    add wave -radix hex -position end sim:/algorithm_2_tb/y_in
    add wave -radix hex -position end sim:/algorithm_2_tb/z_in
    add wave -radix hex -position end sim:/algorithm_2_tb/lookup_angle_0
    add wave -radix hex -position end sim:/algorithm_2_tb/lookup_angle_1
    
    add wave -radix hex -position end sim:/algorithm_2_tb/x_out
    add wave -radix hex -position end sim:/algorithm_2_tb/y_out
    add wave -radix hex -position end sim:/algorithm_2_tb/z_out


}

vlib work

;# Compile components if any
vcom ../src/algorithm_2.vhd
vcom ../sim/algorithm_2_tb.vhd

;# Start simulation
vsim algorithm_2_tb
;# Generate a clock with 1ns period
# force -deposit clk 0 0 ns, 1 0.5 ns -repeat 1 ns

;# Add the waves
AddWaves

;# Run for 50 ns
run 50ns
