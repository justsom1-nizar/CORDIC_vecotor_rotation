proc AddWaves {} {
	;#Add waves we're interested in to the Wave window
    add wave -radix hex -position end sim:/CORDIC_tb/clk

    add wave -radix hex -position end sim:/CORDIC_tb/x_in
    add wave -radix hex -position end sim:/CORDIC_tb/y_in
    add wave -radix hex -position end sim:/CORDIC_tb/angle
    add wave  -radix hex -position end  sim:/cordic_tb/dut/algo_8/stage0_3/stage0_1/unit0/z_out
    add wave -radix hex -position end  sim:/cordic_tb/dut/algo_8/stage0_3/stage0_1/unit1/z_out
    add wave -radix hex -position end  sim:/cordic_tb/dut/algo_8/stage0_3/stage2_3/unit0/z_out
    add wave -radix hex -position end  sim:/cordic_tb/dut/algo_8/stage0_3/stage2_3/unit1/z_out 

    add wave -radix hex -position end  sim:/cordic_tb/dut/algo_8/stage4_7/stage0_1/unit0/z_out
    add wave -radix hex -position end  sim:/cordic_tb/dut/algo_8/stage4_7/stage0_1/unit1/z_out
    add wave -radix hex -position end  sim:/cordic_tb/dut/algo_8/stage4_7/stage2_3/unit0/z_out
    add wave -radix hex -position end  sim:/cordic_tb/dut/algo_8/stage4_7/stage2_3/unit1/z_out

    add wave -radix hex -position end  sim:/cordic_tb/dut/algo_4/stage0_1/unit0/z_out
    add wave -radix hex -position end  sim:/cordic_tb/dut/algo_4/stage0_1/unit1/z_out
    add wave -radix hex -position end  sim:/cordic_tb/dut/algo_4/stage2_3/unit0/z_out
    add wave -radix hex -position end  sim:/cordic_tb/dut/algo_4/stage2_3/unit1/z_out
    
    add wave -radix hex -position end sim:/CORDIC_tb/x_out
    add wave -radix hex -position end sim:/CORDIC_tb/y_out


}

vlib work

;# Compile components if any
vcom ../src/CORDIC_algorithm.vhd
vcom ../src/algorithm_2.vhd
vcom ../src/algorithm_4.vhd
vcom ../src/algorithm_8.vhd
vcom ../src/CORDIC.vhd
vcom ../sim/CORDIC_tb.vhd

;# Start simulation
vsim CORDIC_tb
;# Generate a clock with 1ns period
# force -deposit clk 0 0 ns, 1 0.5 ns -repeat 1 ns

;# Add the waves
AddWaves

;# Run for 150 ns
run 1000ns
