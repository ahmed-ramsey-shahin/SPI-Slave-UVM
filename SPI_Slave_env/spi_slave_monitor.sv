package spi_slave_monitor;
    import spi_slave_seq_item::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    class spi_slave_monitor extends uvm_monitor;
        `uvm_component_utils(spi_slave_monitor);

        virtual spi_slave_if s_if;
        spi_slave_seq_item seq_item;
        uvm_analysis_port #(spi_slave_seq_item) analysis_port;

        function new (string name="spi_slave_monitor", uvm_component parent=null);
            super.new(name, parent);
        endfunction

        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            analysis_port = new("analysis_port", this);
        endfunction

        task run_phase (uvm_phase phase);
            super.run_phase(phase);
            forever begin
                seq_item = spi_slave_seq_item::type_id::create("seq_item");
                @(negedge s_if.clk);
                seq_item.rst_n    = s_if.rst_n;
                seq_item.SS_n     = s_if.SS_n;
                seq_item.MOSI     = s_if.MOSI;
                seq_item.tx_valid = s_if.tx_valid;
                seq_item.tx_data  = s_if.tx_data;
                seq_item.rx_data  = s_if.rx_data;
                seq_item.rx_valid = s_if.rx_valid;
                seq_item.MISO     = s_if.MISO;
                analysis_port.write(seq_item);
                `uvm_info("run_phase", seq_item.convert2string(), UVM_HIGH);
            end
        endtask
    endclass
endpackage

