package spi_slave_driver;
    import spi_slave_seq_item::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    class spi_slave_driver extends uvm_driver #(spi_slave_seq_item);
        `uvm_component_utils(spi_slave_driver);

        spi_slave_seq_item   seq_item;
        virtual spi_slave_if s_if;

        function new (string name="spi_slave_driver", uvm_component parent=null);
            super.new(name, parent);
        endfunction

        task run_phase (uvm_phase phase);
            super.run_phase(phase);
            forever begin
                seq_item = spi_slave_seq_item::type_id::create("seq_item");
                seq_item_port.get_next_item(seq_item);
                s_if.rst_n    = seq_item.rst_n;
                s_if.SS_n     = seq_item.SS_n;
                s_if.tx_valid = seq_item.tx_valid;
                s_if.tx_data  = seq_item.tx_data;
                s_if.MOSI     = seq_item.MOSI;
                @(negedge s_if.clk);
                seq_item_port.item_done();
                `uvm_info(
                    "run_phase",
                    seq_item.convert2string_stim(),
                    UVM_HIGH
                );
            end
        endtask
    endclass
endpackage

