import spi_slave_test::*;
import uvm_pkg::*;
`include "uvm_macros.svh";

module spi_slave_top;
    bit clk;

    // Clock generation
    always #5 clk = ~clk;

    // Interface Instantiation
    spi_slave_if spi_slave_if_inst (clk);

    // DUT Instantiation
    SLAVE slave (
        .MOSI(spi_slave_if_inst.MOSI),
        .MISO(spi_slave_if_inst.MISO),
        .SS_n(spi_slave_if_inst.SS_n),
        .clk(spi_slave_if_inst.clk),
        .rst_n(spi_slave_if_inst.rst_n),
        .rx_data(spi_slave_if_inst.rx_data),
        .rx_valid(spi_slave_if_inst.rx_valid),
        .tx_data(spi_slave_if_inst.tx_data),
        .tx_valid(spi_slave_if_inst.tx_valid)
    );

    // SVA binding
    bind slave spi_slave_sva spi_slave_sva_inst (
        .MOSI(spi_slave_if_inst.MOSI),
        .MISO(spi_slave_if_inst.MISO),
        .SS_n(spi_slave_if_inst.SS_n),
        .clk(spi_slave_if_inst.clk),
        .rst_n(spi_slave_if_inst.rst_n),
        .rx_data(spi_slave_if_inst.rx_data),
        .rx_valid(spi_slave_if_inst.rx_valid),
        .tx_data(spi_slave_if_inst.tx_data),
        .tx_valid(spi_slave_if_inst.tx_valid)
    );

    initial begin
        uvm_config_db#(virtual spi_slave_if)::set(
            null,
            "uvm_test_top",
            "spi_slave_vif",
            spi_slave_if_inst
        );
        run_test("spi_slave_test");
    end
endmodule

