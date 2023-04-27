onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /master_slave_tb/clock
add wave -noupdate /master_slave_tb/Req
add wave -noupdate /master_slave_tb/Address
add wave -noupdate /master_slave_tb/W_R
add wave -noupdate /master_slave_tb/Wdata
add wave -noupdate /master_slave_tb/Rdata
add wave -noupdate /master_slave_tb/Ack
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {50000 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 228
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {0 ps} {76157 ps}
