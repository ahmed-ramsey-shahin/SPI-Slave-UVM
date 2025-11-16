onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -divider Wrapper
add wave -noupdate /spi_wrapper_top/spi_wrapper_if_inst/clk
add wave -noupdate /spi_wrapper_top/spi_wrapper_if_inst/rst_n
add wave -noupdate /spi_wrapper_top/spi_wrapper_if_inst/SS_n
add wave -noupdate -color Magenta /spi_wrapper_top/spi_wrapper_if_inst/MOSI
add wave -noupdate /spi_wrapper_top/spi_wrapper_if_inst/MISO
add wave -noupdate -divider Slave
add wave -noupdate /spi_wrapper_top/spi_slave_if_inst/clk
add wave -noupdate /spi_wrapper_top/spi_slave_if_inst/rst_n
add wave -noupdate /spi_wrapper_top/spi_slave_if_inst/SS_n
add wave -noupdate /spi_wrapper_top/spi_slave_if_inst/MOSI
add wave -noupdate /spi_wrapper_top/spi_slave_if_inst/tx_valid
add wave -noupdate /spi_wrapper_top/spi_slave_if_inst/tx_data
add wave -noupdate /spi_wrapper_top/spi_slave_if_inst/rx_data
add wave -noupdate /spi_wrapper_top/spi_slave_if_inst/rx_valid
add wave -noupdate -color Magenta /spi_wrapper_top/spi_slave_if_inst/MISO
add wave -noupdate -divider RAM
add wave -noupdate /spi_wrapper_top/ram_if_inst/clk
add wave -noupdate /spi_wrapper_top/ram_if_inst/din
add wave -noupdate /spi_wrapper_top/ram_if_inst/rst
add wave -noupdate /spi_wrapper_top/ram_if_inst/rx_valid
add wave -noupdate /spi_wrapper_top/ram_if_inst/dout
add wave -noupdate /spi_wrapper_top/ram_if_inst/tx_valid
add wave -noupdate /spi_wrapper_top/wrapper/RAM_instance/Rd_Addr
add wave -noupdate /spi_wrapper_top/wrapper/RAM_instance/Wr_Addr
add wave -noupdate /spi_wrapper_top/wrapper/RAM_instance/MEM
add wave -noupdate -divider Assertions
add wave -noupdate -expand /spi_wrapper_top/wrapper/spi_wrapper_sva_inst/assert__miso_p
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {153676 ns} 0}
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
WaveRestoreZoom {0 ns} {315042 ns}
