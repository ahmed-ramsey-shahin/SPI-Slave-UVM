onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -divider DUT
add wave -noupdate /spi_slave_top/spi_slave_if_inst/rst_n
add wave -noupdate /spi_slave_top/spi_slave_if_inst/clk
add wave -noupdate /spi_slave_top/spi_slave_if_inst/SS_n
add wave -noupdate -color Magenta /spi_slave_top/spi_slave_if_inst/MOSI
add wave -noupdate /spi_slave_top/spi_slave_if_inst/tx_valid
add wave -noupdate /spi_slave_top/slave/tx_valid_reg
add wave -noupdate -color Magenta /spi_slave_top/spi_slave_if_inst/MISO
add wave -noupdate -radix hexadecimal /spi_slave_top/spi_slave_if_inst/tx_data
add wave -noupdate /spi_slave_top/spi_slave_if_inst/rx_valid
add wave -noupdate -radix hexadecimal -childformat {{{/spi_slave_top/spi_slave_if_inst/rx_data[9]} -radix hexadecimal} {{/spi_slave_top/spi_slave_if_inst/rx_data[8]} -radix hexadecimal} {{/spi_slave_top/spi_slave_if_inst/rx_data[7]} -radix hexadecimal} {{/spi_slave_top/spi_slave_if_inst/rx_data[6]} -radix hexadecimal} {{/spi_slave_top/spi_slave_if_inst/rx_data[5]} -radix hexadecimal} {{/spi_slave_top/spi_slave_if_inst/rx_data[4]} -radix hexadecimal} {{/spi_slave_top/spi_slave_if_inst/rx_data[3]} -radix hexadecimal} {{/spi_slave_top/spi_slave_if_inst/rx_data[2]} -radix hexadecimal} {{/spi_slave_top/spi_slave_if_inst/rx_data[1]} -radix hexadecimal} {{/spi_slave_top/spi_slave_if_inst/rx_data[0]} -radix hexadecimal}} -subitemconfig {{/spi_slave_top/spi_slave_if_inst/rx_data[9]} {-height 16 -radix hexadecimal} {/spi_slave_top/spi_slave_if_inst/rx_data[8]} {-height 16 -radix hexadecimal} {/spi_slave_top/spi_slave_if_inst/rx_data[7]} {-height 16 -radix hexadecimal} {/spi_slave_top/spi_slave_if_inst/rx_data[6]} {-height 16 -radix hexadecimal} {/spi_slave_top/spi_slave_if_inst/rx_data[5]} {-height 16 -radix hexadecimal} {/spi_slave_top/spi_slave_if_inst/rx_data[4]} {-height 16 -radix hexadecimal} {/spi_slave_top/spi_slave_if_inst/rx_data[3]} {-height 16 -radix hexadecimal} {/spi_slave_top/spi_slave_if_inst/rx_data[2]} {-height 16 -radix hexadecimal} {/spi_slave_top/spi_slave_if_inst/rx_data[1]} {-height 16 -radix hexadecimal} {/spi_slave_top/spi_slave_if_inst/rx_data[0]} {-height 16 -radix hexadecimal}} /spi_slave_top/spi_slave_if_inst/rx_data
add wave -noupdate /spi_slave_top/slave/received_address
add wave -noupdate /spi_slave_top/slave/cs
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {44340 ns} 0}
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
WaveRestoreZoom {44134 ns} {44546 ns}
