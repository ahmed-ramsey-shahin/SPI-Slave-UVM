module ram_sva (
    input logic       clk,
    input logic       rst_n,
    input logic [9:0] din,
    input logic       rx_valid,
    input logic [7:0] dout,
    input logic       tx_valid
);
    property reset_p;
        @(posedge clk) ~rst_n |=> (dout == 8'h00 && tx_valid == 1'b0);
    endproperty

    property tx_valid_low_p;
        @(posedge clk) disable iff (~rst_n) ~&din[9:8] |=> ~tx_valid;
    endproperty

    property tx_valid_high_p;
        @(posedge clk) disable iff (~rst_n) &din[9:8] && rx_valid |=> tx_valid ##1 ~tx_valid[->1];
    endproperty

    property write_data_follows_write_address_p;
        @(posedge clk) disable iff (~rst_n) ~|din[9:8] |-> (din[9:8] == 2'd1) [->1];
    endproperty

    property read_data_follows_read_address_p;
        @(posedge clk) disable iff (~rst_n) (din[9:8] == 2'd2) |-> &din[9:8] [->1];
    endproperty

    assert property (reset_p);
    cover  property (reset_p);

    assert property (tx_valid_low_p);
    cover  property (tx_valid_low_p);

    assert property (tx_valid_high_p);
    cover  property (tx_valid_high_p);

    assert property (write_data_follows_write_address_p);
    cover  property (write_data_follows_write_address_p);

    assert property (read_data_follows_read_address_p);
    cover  property (read_data_follows_read_address_p);
endmodule

