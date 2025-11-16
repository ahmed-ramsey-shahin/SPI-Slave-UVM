package spi_wrapper_driver;
    import spi_wrapper_seq_item::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    class spi_wrapper_driver extends uvm_driver #(spi_wrapper_seq_item);
        `uvm_component_utils(spi_wrapper_driver);

        virtual spi_wrapper_if w_if;
        spi_wrapper_seq_item seq_item;

        function new (string name="spi_wrapper_driver", uvm_component parent=null);
            super.new(name, parent);
        endfunction

        task run_phase (uvm_phase phase);
            super.run_phase(phase);
            forever begin
                seq_item = spi_wrapper_seq_item::type_id::create("seq_item");
                seq_item_port.get_next_item(seq_item);
                w_if.SS_n  = seq_item.SS_n;
                w_if.MOSI  = seq_item.MOSI;
                w_if.rst_n = seq_item.rst_n;
                @(negedge w_if.clk);
                `uvm_info(
                    "run_phase",
                    seq_item.convert2string_stim(),
                    UVM_HIGH
                );
                seq_item_port.item_done();
            end
        endtask
    endclass
endpackage

