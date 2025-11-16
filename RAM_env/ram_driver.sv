package ram_driver;
    import ram_seq_item::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    class ram_driver extends uvm_driver #(ram_seq_item);
        `uvm_component_utils(ram_driver);

        ram_seq_item   seq_item;
        virtual ram_if r_if;

        function new (string name="ram_driver", uvm_component parent=null);
            super.new(name, parent);
        endfunction

        task run_phase (uvm_phase phase);
            super.run_phase(phase);
            forever begin
                seq_item = ram_seq_item::type_id::create("seq_item");
                seq_item_port.get_next_item(seq_item);
                r_if.rst      = seq_item.rst;
                r_if.rx_valid = seq_item.rx_valid;
                r_if.din      = seq_item.din;
                @(negedge r_if.clk);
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

