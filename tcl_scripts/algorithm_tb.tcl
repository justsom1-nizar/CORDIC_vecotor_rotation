proc AddWaves {} {

    ;# Add waves in hexadecimal
    add wave -radix hex -position end sim:/algorithm_tb/x_in 
    add wave -radix hex -position end sim:/algorithm_tb/y_in
    add wave -radix hex -position end sim:/algorithm_tb/z_in
    add wave -radix hex -position end sim:/algorithm_tb/lookup_angle
    add wave -radix hex -position end sim:/algorithm_tb/x_out
    add wave -radix hex -position end sim:/algorithm_tb/y_out
    add wave -radix hex -position end sim:/algorithm_tb/z_out

    add wave -radix hex -position end sim:/algorithm_tb/uut/x_shifted
    add wave -radix hex -position end sim:/algorithm_tb/uut/y_shifted
}


vlib work

;# Compile components if any
vcom ../src/CORDIC_algorithm.vhd
vcom ../sim/algorithm_tb.vhd

;# Start simulation
vsim algorithm_tb
;# Generate a clock with 1ns period
# force -deposit clk 0 0 ns, 1 0.5 ns -repeat 1 ns

;# Add the waves
AddWaves

;# Run for 50 ns
run 50ns
