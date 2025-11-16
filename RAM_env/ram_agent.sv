package ram_agent;
    import ram_cfg::*;
    import ram_driver::*;
    import ram_sequencer::*;
    import ram_monitor::*;
    import ram_seq_item::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    class ram_agent extends uvm_agent;
        `uvm_component_utils(ram_agent);

        uvm_analysis_port #(ram_seq_item) analysis_port;
        ram_driver                        driver;
        ram_sequencer                     sqr;
        ram_monitor                       monitor;
        ram_cfg                           cfg;

        function new (string name="ram_agent", uvm_component parent=null);
            super.new(name, parent);
        endfunction

        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            if (~uvm_config_db#(ram_cfg)::get(this, "", "ram_cfg", cfg)) begin
                `uvm_fatal("build_phase", "Could not read ram configuartion from the config db");
            end
            if (cfg.is_active == UVM_ACTIVE) begin
                driver = ram_driver::type_id::create("driver", this);
                sqr    = ram_sequencer::type_id::create("sqr", this);
            end
            monitor       = ram_monitor::type_id::create("monitor", this);
            analysis_port = new ("analysis_port", this);
        endfunction

        function void connect_phase (uvm_phase phase);
            super.connect_phase(phase);
            if (cfg.is_active == UVM_ACTIVE) begin
                driver.r_if = cfg.r_if;
                driver.seq_item_port.connect(sqr.seq_item_export);
            end
            monitor.r_if = cfg.r_if;
            monitor.analysis_port.connect(analysis_port);
        endfunction
    endclass
endpackage

