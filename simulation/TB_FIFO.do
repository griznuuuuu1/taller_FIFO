onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /tb_fifo/TB_CLK
add wave -noupdate /tb_fifo/TB_RESET
add wave -noupdate -color {Medium Orchid} /tb_fifo/TB_RD
add wave -noupdate -color Plum /tb_fifo/TB_WR
add wave -noupdate -color Aquamarine -radix unsigned /tb_fifo/TB_W_DATA
add wave -noupdate -color {Orange Red} /tb_fifo/TB_EMPTY
add wave -noupdate -color {Orange Red} /tb_fifo/TB_FULL
add wave -noupdate -color Cyan -radix unsigned /tb_fifo/TB_R_DATA
add wave -noupdate /tb_fifo/DUT/CTRL_UNIT/WR_OP
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {56800 ps} 0}
quietly wave cursor active 0
configure wave -namecolwidth 150
configure wave -valuecolwidth 65
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {0 ps} {105 ns}
