package spi_slave_test;
    import spi_slave_env::*;
    import spi_slave_rst_seq::*;
    import spi_slave_main_seq::*;
    import spi_slave_cfg::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    class spi_slave_test extends uvm_test;
        `uvm_component_utils(spi_slave_test);

        spi_slave_env env;
        spi_slave_rst_seq rst_seq;
        spi_slave_main_seq main_seq;
        spi_slave_cfg cfg;

        function new (string name="spi_slave_test", uvm_component parent=null);
            super.new(name, parent);
        endfunction

        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            env      = spi_slave_env::type_id::create("env", this);
            main_seq = spi_slave_main_seq::type_id::create("main_seq");
            rst_seq  = spi_slave_rst_seq::type_id::create("rst_seq");
            cfg      = spi_slave_cfg::type_id::create("cfg");
            if (~uvm_config_db#(virtual spi_slave_if)::get(this, "", "spi_slave_vif", cfg.s_if)) begin
                `uvm_fatal(
                    "build_phase",
                    "Could not read virtual spi slave interface from the config db"
                );
            end
            cfg.is_active = UVM_ACTIVE;
            uvm_config_db#(spi_slave_cfg)::set(this, "*", "spi_slave_cfg", cfg);
        endfunction

        task run_phase (uvm_phase phase);
            super.run_phase(phase);
            phase.raise_objection(this);
            `uvm_info("run_phase", "Reset sequence started.", UVM_NONE);
            rst_seq.start(env.agent.sqr);
            `uvm_info("run_phase", "Reset ssequence finished.", UVM_NONE);
            `uvm_info("run_phase", "Main sequence started.", UVM_NONE);
            main_seq.start(env.agent.sqr);
            `uvm_info("run_phase", "Main ssequence finished.", UVM_NONE);
            phase.drop_objection(this);
        endtask
    endclass
endpackage

