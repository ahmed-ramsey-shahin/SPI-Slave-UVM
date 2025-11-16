onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /ram_top/ram_if_instance/clk
add wave -noupdate /ram_top/ram_if_instance/rst
add wave -noupdate /ram_top/ram_if_instance/rx_valid
add wave -noupdate -radix binary /ram_top/ram_if_instance/din
add wave -noupdate /ram_top/ram_if_instance/tx_valid
add wave -noupdate -radix binary /ram_top/ram_if_instance/dout
add wave -noupdate /uvm_root/uvm_test_top/env/scoreboard/tx_valid_ref
add wave -noupdate /uvm_root/uvm_test_top/env/scoreboard/tx_valid_ref
add wave -noupdate -divider Assertions
add wave -noupdate /ram_top/ram/ram_sva_inst/assert__reset_p
add wave -noupdate /ram_top/ram/ram_sva_inst/assert__tx_valid_low_p
add wave -noupdate /ram_top/ram/ram_sva_inst/assert__tx_valid_high_p
add wave -noupdate /ram_top/ram/ram_sva_inst/assert__write_data_follows_write_address_p
add wave -noupdate /ram_top/ram/ram_sva_inst/assert__read_data_follows_read_address_p
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {299230 ns} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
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
WaveRestoreZoom {299060 ns} {300060 ns}
