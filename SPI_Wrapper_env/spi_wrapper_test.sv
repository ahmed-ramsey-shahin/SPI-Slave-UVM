package spi_wrapper_test;
    import spi_wrapper_env::*;
    import spi_wrapper_rst_seq::*;
    import spi_wrapper_cfg::*;
    import spi_wrapper_rst_seq::*;
    import spi_wrapper_write_seq::*;
    import spi_wrapper_read_seq::*;
    import spi_wrapper_write_read_seq::*;
    import spi_slave_env::*;
    import spi_slave_cfg::*;
    import ram_env::*;
    import ram_cfg::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    class spi_wrapper_test extends uvm_test;
        `uvm_component_utils(spi_wrapper_test);

        spi_wrapper_env        w_env;
        spi_wrapper_cfg        w_cfg;
        spi_slave_env          s_env;
        spi_slave_cfg          s_cfg;
        ram_env                r_env;
        ram_cfg                r_cfg;
        spi_wrapper_rst_seq    rst_seq;
        spi_wrapper_write_seq  write_seq;
        spi_wrapper_read_seq   read_seq;
        spi_wrapper_write_read_seq write_read_seq;

        function new (string name="spi_wrapper_test", uvm_component parent=null);
            super.new(name, parent);
        endfunction

        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            w_env          = spi_wrapper_env::type_id::create("w_env", this);
            w_cfg          = spi_wrapper_cfg::type_id::create("w_cfg");
            s_env          = spi_slave_env::type_id::create("s_env", this);
            s_cfg          = spi_slave_cfg::type_id::create("s_cfg");
            r_env          = ram_env::type_id::create("r_env", this);
            r_cfg          = ram_cfg::type_id::create("r_cfg");
            rst_seq        = spi_wrapper_rst_seq::type_id::create("rst_seq");
            write_seq      = spi_wrapper_write_seq::type_id::create("write_seq");
            read_seq       = spi_wrapper_read_seq::type_id::create("read_seq");
            write_read_seq = spi_wrapper_write_read_seq::type_id::create("write_read_seq");
            if (~uvm_config_db#(virtual spi_wrapper_if)::get(this, "", "spi_wrapper_vif", w_cfg.w_if)) begin
                `uvm_fatal(
                    "build_phase",
                    "Could not read virtual spi wrapper interface from the config db"
                );
            end
            if (~uvm_config_db#(virtual spi_slave_if)::get(this, "", "spi_slave_vif", s_cfg.s_if)) begin
                `uvm_fatal(
                    "build_phase",
                    "Could not read virtual spi slave interface from the config db"
                );
            end
            if (~uvm_config_db#(virtual ram_if)::get(this, "", "ram_vif", r_cfg.r_if)) begin
                `uvm_fatal(
                    "build_phase",
                    "Could not read virtual ram interface from the config db"
                );
            end
            w_cfg.is_active = UVM_ACTIVE;
            s_cfg.is_active = UVM_PASSIVE;
            r_cfg.is_active = UVM_PASSIVE;
            uvm_config_db#(spi_wrapper_cfg)::set(this, "*", "spi_wrapper_cfg", w_cfg);
            uvm_config_db#(spi_slave_cfg)::set(this, "*", "spi_slave_cfg", s_cfg);
            uvm_config_db#(ram_cfg)::set(this, "*", "ram_cfg", r_cfg);
        endfunction

        task run_phase (uvm_phase phase);
            super.run_phase(phase);
            phase.raise_objection(this);
            `uvm_info("run_phase", "Reset sequence started.", UVM_NONE);
            rst_seq.start(w_env.agent.sqr);
            `uvm_info("run_phase", "Reset ssequence finished.", UVM_NONE);
            `uvm_info("run_phase", "Write sequence started.", UVM_NONE);
            write_seq.start(w_env.agent.sqr);
            `uvm_info("run_phase", "Write sequence finished.", UVM_NONE);
            `uvm_info("run_phase", "Reset sequence started.", UVM_NONE);
            rst_seq.start(w_env.agent.sqr);
            `uvm_info("run_phase", "Reset ssequence finished.", UVM_NONE);
            `uvm_info("run_phase", "Read sequence started.", UVM_NONE);
            read_seq.start(w_env.agent.sqr);
            `uvm_info("run_phase", "Read sequence finished.", UVM_NONE);
            `uvm_info("run_phase", "Reset sequence started.", UVM_NONE);
            rst_seq.start(w_env.agent.sqr);
            `uvm_info("run_phase", "Reset ssequence finished.", UVM_NONE);
            `uvm_info("run_phase", "Write read sequence started.", UVM_NONE);
            write_read_seq.start(w_env.agent.sqr);
            `uvm_info("run_phase", "Write read sequence finished.", UVM_NONE);
            `uvm_info("run_phase", "Reset sequence started.", UVM_NONE);
            rst_seq.start(w_env.agent.sqr);
            `uvm_info("run_phase", "Reset ssequence finished.", UVM_NONE);
            phase.drop_objection(this);
        endtask
    endclass
endpackage

