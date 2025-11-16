package spi_slave_agent;
    import spi_slave_seq_item::*;
    import spi_slave_driver::*;
    import spi_slave_monitor::*;
    import spi_slave_sequencer::*;
    import spi_slave_cfg::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    class spi_slave_agent extends uvm_agent;
        `uvm_component_utils(spi_slave_agent);

        uvm_analysis_port #(spi_slave_seq_item) analysis_port;
        spi_slave_driver driver;
        spi_slave_monitor monitor;
        spi_slave_sequencer sqr;
        spi_slave_cfg cfg;

        function new (string name="spi_slave_agent", uvm_component parent=null);
            super.new(name, parent);
        endfunction

        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            if (~uvm_config_db#(spi_slave_cfg)::get(this, "", "spi_slave_cfg", cfg)) begin
                `uvm_fatal (
                    "build_phase",
                    "Could not read spi slave configuartion from the config db"
                );
            end
            if (cfg.is_active == UVM_ACTIVE) begin
                driver = spi_slave_driver::type_id::create("driver", this);
                sqr    = spi_slave_sequencer::type_id::create("sqr", this);
            end
            monitor       = spi_slave_monitor::type_id::create("monitor", this);
            analysis_port = new("analysis_port", this);
        endfunction

        function void connect_phase (uvm_phase phase);
            super.connect_phase(phase);
            if (cfg.is_active == UVM_ACTIVE) begin
                driver.seq_item_port.connect(sqr.seq_item_export);
                driver.s_if = cfg.s_if;
            end
            monitor.s_if = cfg.s_if;
            monitor.analysis_port.connect(analysis_port);
        endfunction
    endclass
endpackage

