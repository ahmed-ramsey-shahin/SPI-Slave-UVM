import spi_wrapper_test::*;
import uvm_pkg::*;
`include "uvm_macros.svh";

module spi_wrapper_top;
    // Clock generation
    bit clk;
    always #5 clk = ~clk;

    // Design
    spi_wrapper_if spi_wrapper_if_inst (clk);
    spi_slave_if   spi_slave_if_inst (clk);
    ram_if         ram_if_inst (clk);

    // DUT Instantition
    WRAPPER wrapper (
        .clk(clk),
        .rst_n(spi_wrapper_if_inst.rst_n),
        .SS_n(spi_wrapper_if_inst.SS_n),
        .MOSI(spi_wrapper_if_inst.MOSI),
        .MISO(spi_wrapper_if_inst.MISO)
    );

    bind wrapper spi_wrapper_sva spi_wrapper_sva_inst (
        .clk(clk),
        .SS_n(spi_wrapper_if_inst.SS_n),
        .rst_n(spi_wrapper_if_inst.rst_n),
        .MOSI(spi_wrapper_if_inst.MOSI),
        .MISO(spi_wrapper_if_inst.MISO)
    );

    bind RAM ram_sva ram_sva_inst (
        .clk(ram_if_inst.clk),
        .din(ram_if_inst.din),
        .dout(ram_if_inst.dout),
        .rx_valid(ram_if_inst.rx_valid),
        .tx_valid(ram_if_inst.tx_valid),
        .rst_n(ram_if_inst.rst)
    );

    bind SLAVE spi_slave_sva spi_slave_sva_inst (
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

    // spi slave interface connection
    assign spi_slave_if_inst.SS_n     = wrapper.SS_n;
    assign spi_slave_if_inst.rst_n    = wrapper.rst_n;
    assign spi_slave_if_inst.MOSI     = wrapper.MOSI;
    assign spi_slave_if_inst.tx_valid = wrapper.tx_valid;
    assign spi_slave_if_inst.tx_data  = wrapper.tx_data_dout;
    assign spi_slave_if_inst.rx_valid = wrapper.rx_valid;
    assign spi_slave_if_inst.rx_data  = wrapper.rx_data_din;
    assign spi_slave_if_inst.MISO     = wrapper.MISO;

    // ram interface connection
    assign ram_if_inst.din      = wrapper.rx_data_din;
    assign ram_if_inst.rst      = wrapper.rst_n;
    assign ram_if_inst.rx_valid = wrapper.rx_valid;
    assign ram_if_inst.tx_valid = wrapper.tx_valid;
    assign ram_if_inst.dout     = wrapper.tx_data_dout;

    initial begin
        uvm_config_db#(virtual spi_slave_if)::set(
            null,
            "uvm_test_top",
            "spi_slave_vif",
            spi_slave_if_inst
        );
        uvm_config_db#(virtual spi_wrapper_if)::set(
            null,
            "uvm_test_top",
            "spi_wrapper_vif",
            spi_wrapper_if_inst
        );
        uvm_config_db#(virtual ram_if)::set(null, "uvm_test_top", "ram_vif", ram_if_inst);
        run_test("spi_wrapper_test");
    end
endmodule

