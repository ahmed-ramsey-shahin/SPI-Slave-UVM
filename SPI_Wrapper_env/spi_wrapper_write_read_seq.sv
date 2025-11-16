package spi_wrapper_write_read_seq;
    import spi_wrapper_shared_pkg::*;
    import spi_wrapper_seq_item::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    class spi_wrapper_write_read_seq extends uvm_sequence #(spi_wrapper_seq_item);
        `uvm_object_utils(spi_wrapper_write_read_seq);

        spi_wrapper_seq_item seq_item;
        spi_wrapper_seq_item seq_creator;

        function new (string name="spi_wrapper_write_read_seq");
            super.new(name);
        endfunction

        task body ();
            seq_creator = spi_wrapper_seq_item::type_id::create("seq_creator");
            seq_creator.write_read = 1'b1;
            seq_creator.change_constraint_mode();
            repeat (no_test_cases) begin
                seq_item = spi_wrapper_seq_item::type_id::create("seq_item");
                start_item(seq_item);
                assert(seq_creator.randomize());
                seq_item.copy(seq_creator);
                finish_item(seq_item);
            end
        endtask
    endclass
endpackage

