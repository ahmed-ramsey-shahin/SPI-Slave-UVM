package ram_monitor;
    import ram_seq_item::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    class ram_monitor extends uvm_monitor;
        `uvm_component_utils(ram_monitor);

        ram_seq_item                      seq_item;
        uvm_analysis_port #(ram_seq_item) analysis_port;
        virtual ram_if                    r_if;

        function new (string name="ram_monitor", uvm_component parent=null);
            super.new(name, parent);
        endfunction

        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            analysis_port = new("analysis_port", this);
        endfunction

        task run_phase (uvm_phase phase);
            super.run_phase(phase);
            forever begin
                seq_item = ram_seq_item::type_id::create("seq_item");
                @(negedge r_if.clk);
                seq_item.rst      = r_if.rst;
                seq_item.din      = r_if.din;
                seq_item.rx_valid = r_if.rx_valid;
                seq_item.tx_valid = r_if.tx_valid;
                seq_item.dout     = r_if.dout;
                analysis_port.write(seq_item);
                `uvm_info("run_phase", seq_item.convert2string(), UVM_HIGH);
            end
        endtask
    endclass
endpackage

