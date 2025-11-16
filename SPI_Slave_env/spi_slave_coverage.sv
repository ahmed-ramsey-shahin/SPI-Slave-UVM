package spi_slave_coverage;
    import spi_slave_seq_item::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    class spi_slave_coverage extends uvm_component;
        `uvm_component_utils(spi_slave_coverage);

        spi_slave_seq_item seq_item;
        uvm_analysis_export #(spi_slave_seq_item) analysis_export;
        uvm_tlm_analysis_fifo #(spi_slave_seq_item) analysis_fifo;

        covergroup cvg;
            rx_data_values_cp : coverpoint seq_item.rx_data[9:8];

            rx_data_trans_cp  : coverpoint seq_item.rx_data[9:8] {
                bins transition_1  = (2'b00 => 2'b01);
                bins transition_2  = (2'b00 => 2'b10);
                bins transition_3  = (2'b01 => 2'b00);
                bins transition_4  = (2'b01 => 2'b11);
                bins transition_5  = (2'b10 => 2'b00);
                bins transition_6  = (2'b10 => 2'b11);
                bins transition_7 = (2'b11 => 2'b00);
                bins transition_8 = (2'b11 => 2'b01);
                bins transition_9 = (2'b11 => 2'b10);
            }

            ss_n_cp : coverpoint seq_item.SS_n {
                bins full_transaction = (1'b1 => 1'b0[*13] => 1'b1);
                bins extended_transaction = (1'b1 => 1'b0[*23] => 1'b1);
            }

            MOSI_trans_cp : coverpoint seq_item.MOSI {
                bins write_address_trans = (1'b0 => 1'b0 => 1'b0);
                bins write_data_trans    = (1'b0 => 1'b0 => 1'b1);
                bins read_address_trans  = (1'b1 => 1'b1 => 1'b0);
                bins read_data_trans     = (1'b1 => 1'b1 => 1'b1);
            }

            SS_n_cp : coverpoint seq_item.SS_n {
                option.weight = 0;
                bins active   = {0};
                bins inactive = {1};
            }

            MOSI_cp : coverpoint seq_item.MOSI {
                option.weight = 0;
                bins low  = {0};
                bins high = {1};
            }

            SS_MOSI_cross : cross SS_n_cp, MOSI_cp {
                ignore_bins ignore_when_inactive = binsof(SS_n_cp.inactive);
            }
        endgroup

        function new (string name="spi_slave_coverage", uvm_component parent=null);
            super.new(name, parent);
            cvg = new();
        endfunction

        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            analysis_export = new("analysis_export", this);
            analysis_fifo = new("analysis_fifo", this);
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

