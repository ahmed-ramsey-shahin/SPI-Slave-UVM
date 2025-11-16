module spi_wrapper_sva (
    input clk,
    input rst_n,
    input SS_n,
    input MISO,
    input MOSI
);
    property reset_p;
        @(posedge clk) !rst_n |=> (MISO == 1'b0);
    endproperty

    property stable_miso_write_add_p;
        @(posedge clk) disable iff (~rst_n || MISO === 1'bx) SS_n |=> ~SS_n |=> ~MOSI |=> ~MOSI |=> ~MOSI |=> $stable(MISO) until SS_n;
    endproperty

    property stable_miso_write_data_p;
        @(posedge clk) disable iff (~rst_n || MISO === 1'bx) SS_n |=> ~SS_n |=> ~MOSI |=> ~MOSI |=> MOSI |=> $stable(MISO) until SS_n;
    endproperty

    property stable_miso_read_add_p;
        @(posedge clk) disable iff (~rst_n || MISO === 1'bx) SS_n |=> ~SS_n |=> MOSI |=> MOSI |=> ~MOSI |=> $stable(MISO) until SS_n;
    endproperty

    assert property (reset_p);
    cover  property (reset_p);

    assert property (stable_miso_write_add_p);
    cover  property (stable_miso_write_add_p);

    assert property (stable_miso_write_data_p);
    cover  property (stable_miso_write_data_p);

    assert property (stable_miso_read_add_p);
    cover  property (stable_miso_read_add_p);
endmodule

