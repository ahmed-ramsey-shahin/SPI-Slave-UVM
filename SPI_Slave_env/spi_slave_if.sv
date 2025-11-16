interface spi_slave_if (input clk);
    logic       rst_n;
    logic       SS_n;
    logic       MOSI;
    logic       tx_valid;
    logic [7:0] tx_data;
    logic [9:0] rx_data;
    logic       rx_valid;
    logic       MISO;
endinterface

