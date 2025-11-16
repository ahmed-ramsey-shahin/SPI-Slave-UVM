package spi_slave_rst_seq;
    import spi_slave_seq_item::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    class spi_slave_rst_seq extends uvm_sequence #(spi_slave_seq_item);
        `uvm_object_utils(spi_slave_rst_seq);

        spi_slave_seq_item seq_item;

        function new (string name="spi_slave_rst_seq");
            super.new(name);
        endfunction

        task body ();
            seq_item = spi_slave_seq_item::type_id::create("seq_item");
            start_item(seq_item);
            seq_item.rst_n    = 1'b0;
            seq_item.SS_n     = 1'b0;
            seq_item.MOSI     = 1'b0;
            seq_item.tx_valid = 1'b0;
            seq_item.tx_data  = 8'd0;
            finish_item(seq_item);
        endtask
    endclass
endpackage

