package spi_wrapper_agent;
    import spi_wrapper_cfg::*;
    import spi_wrapper_seq_item::*;
    import spi_wrapper_driver::*;
    import spi_wrapper_sequencer::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    class spi_wrapper_agent extends uvm_agent;
        `uvm_component_utils(spi_wrapper_agent);

        uvm_analysis_port #(spi_wrapper_seq_item) analysis_port;
        spi_wrapper_cfg       cfg;
        spi_wrapper_sequencer sqr;
        spi_wrapper_driver    driver;

        function new (string name="spi_wrapper_agent", uvm_component parent=null);
            super.new(name, parent);
        endfunction

        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            if (~uvm_config_db#(spi_wrapper_cfg)::get(this, "", "spi_wrapper_cfg", cfg)) begin
                `uvm_fatal (
                    "build_phase",
                    "Could not read spi wrapper configuartion from the config db"
                );
            end
            if (cfg.is_active == UVM_ACTIVE) begin
                driver = spi_wrapper_driver::type_id::create("driver", this);
                sqr    = spi_wrapper_sequencer::type_id::create("sqr", this);
            end
            analysis_port = new("analysis_port", this);
        endfunction

        function void connect_phase (uvm_phase phase);
            super.connect_phase(phase);
            if (cfg.is_active == UVM_ACTIVE) begin
                driver.seq_item_port.connect(sqr.seq_item_export);
                driver.w_if = cfg.w_if;
            end
        endfunction
    endclass
endpackage

