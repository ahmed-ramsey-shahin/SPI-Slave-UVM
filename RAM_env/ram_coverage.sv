package ram_coverage;
    import ram_seq_item::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    class ram_coverage extends uvm_component;
        `uvm_component_utils(ram_coverage);

        ram_seq_item                          seq_item;
        uvm_analysis_export   #(ram_seq_item) analysis_export;
        uvm_tlm_analysis_fifo #(ram_seq_item) analysis_fifo;

        covergroup cvg;
            operation_cp : coverpoint seq_item.din[9:8];

            write_address_data_cp : coverpoint seq_item.din[9:8] {
                bins address_then_data_bin = (2'b00 => 2'b01);
            }

            read_address_data_cp : coverpoint seq_item.din[9:8] {
                bins address_then_data_bin = (2'b10 => 2'b11);
            }

            write_read_cp : coverpoint seq_item.din[9:8] {
                bins write_read_bin = (2'b00 => 2'b01 => 2'b10 => 2'b11);
            }

            read_address_cp : coverpoint seq_item.din[9:8] {
                option.weight = 0;
                bins read_bin = {2'b11};
            }

            tx_valid_h_cp : coverpoint seq_item.tx_valid {
                bins h_bin = {1'b1};
            }

            operation_rx_valid_cross : cross operation_cp, seq_item.rx_valid;

            read_data_tx_valid_cross : cross read_address_cp, tx_valid_h_cp;
        endgroup

        function new (string name="ram_coverage", uvm_component parent=null);
            super.new(name, parent);
            cvg = new();
        endfunction

        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            analysis_export = new("analysis_export", this);
            analysis_fifo   = new("analysis_fifo", this);
        endfunction

        function void connect_phase (uvm_phase phase);
            super.connect_phase(phase);
            analysis_export.connect(analysis_fifo.analysis_export);
        endfunction

        task run_phase (uvm_phase phase);
            super.run_phase(phase);
            forever begin
                analysis_fifo.get(seq_item);
                cvg.sample();
            end
        endtask
    endclass
endpackage

