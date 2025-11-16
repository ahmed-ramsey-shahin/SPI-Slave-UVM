package spi_slave_main_seq;
    import spi_slave_shared_pkg::*;
    import spi_slave_seq_item::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    class spi_slave_main_seq extends uvm_sequence #(spi_slave_seq_item);
        `uvm_object_utils(spi_slave_main_seq);

        spi_slave_seq_item seq_creator;
        spi_slave_seq_item seq_item;

        function new (string name="spi_slave_main_seq");
            super.new(name);
        endfunction

        task body ();
            seq_creator = spi_slave_seq_item::type_id::create("seq_creator");
            repeat (no_test_cases) begin
                seq_item = spi_slave_seq_item::type_id::create("seq_item");
                start_item(seq_item);
                assert(seq_creator.randomize());
                seq_item.copy(seq_creator);
                finish_item(seq_item);
            end
        endtask
    endclass
endpackage

