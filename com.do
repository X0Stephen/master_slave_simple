vcom master_slave.vhd
vcom master_slave_tb.vhd 
vsim work.master_slave_tb
add wave -position insertpoint sim:/master_slave_tb/UUT/*

run -all