package ram_write_read_seq;
    import ram_shared_pkg::*;
    import ram_seq_item::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    class ram_write_read_seq extends uvm_sequence #(ram_seq_item);
        `uvm_object_utils(ram_write_read_seq);

        ram_seq_item seq_item;

        function new (string name="ram_write_read_seq");
            super.new(name);
        endfunction

        task body ();
            repeat (no_test_cases) begin
                seq_item = ram_seq_item::type_id::create("seq_item");
                start_item(seq_item);
                seq_item.read_only_seq_c.constraint_mode(0);
                seq_item.write_only_seq_c.constraint_mode(0);
                assert(seq_item.randomize());
                finish_item(seq_item);
            end
        endtask
    endclass
endpackage

