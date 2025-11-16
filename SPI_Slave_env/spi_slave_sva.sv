module spi_slave_sva (
    input logic       MOSI,
    input logic       MISO,
    input logic       SS_n,
    input logic       clk,
    input logic       rst_n,
    input logic [9:0] rx_data,
    input logic       rx_valid,
    input logic [7:0] tx_data,
    input logic       tx_valid
);
    property reset_p;
        @(posedge clk) !rst_n |=> (MISO == 1'b0 && rx_valid == 1'b0 && rx_data == 8'd0);
    endproperty

    property write_add_p;
        @(posedge clk) disable iff (~rst_n) SS_n |=> ##1 ~MOSI[*3] |-> ##10 rx_valid;
    endproperty

    property write_data_p;
        @(posedge clk) disable iff (~rst_n) SS_n |=> ##1 ~MOSI[*2] |=> MOSI |-> ##10 rx_valid;
    endproperty

    property read_add_p;
        @(posedge clk) disable iff (~rst_n) SS_n |=> ##1 MOSI[*2] |=> ~MOSI |-> ##10 rx_valid;
    endproperty

    property read_data_p;
        @(posedge clk) disable iff (~rst_n) SS_n |=> ##1 MOSI[*3] |-> ##10 rx_valid;
    endproperty

    property SS_n_p;
        @(posedge clk) disable iff (~rst_n) SS_n |-> ~SS_n[->1];
    endproperty

    assert property (reset_p);
    cover  property (reset_p);

    assert property (write_add_p);
    cover  property (write_add_p);

    assert property (write_data_p);
    cover  property (write_data_p);

    assert property (read_add_p);
    cover  property (read_add_p);

    assert property (read_data_p);
    cover  property (read_data_p);

    assert property (SS_n_p);
    cover  property (SS_n_p);
endmodule

