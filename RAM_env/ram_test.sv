package ram_test;
    import ram_cfg::*;
    import ram_read_seq::*;
    import ram_write_seq::*;
    import ram_rst_seq::*;
    import ram_write_read_seq::*;
    import ram_env::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    class ram_test extends uvm_test;
        `uvm_component_utils(ram_test);

        ram_env            env;
        ram_cfg            cfg;
        ram_rst_seq        rst_seq;
        ram_write_read_seq write_read_seq;
        ram_read_seq       read_seq;
        ram_write_seq      write_seq;

        function new (string name="ram_test", uvm_component parent=null);
            super.new(name, parent);
        endfunction

        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            env            = ram_env::type_id::create("env", this);
            cfg            = ram_cfg::type_id::create("cfg");
            write_read_seq = ram_write_read_seq::type_id::create("write_read_seq");
            read_seq       = ram_read_seq::type_id::create("read_seq");
            write_seq      = ram_write_seq::type_id::create("write_seq");
            rst_seq        = ram_rst_seq::type_id::create("rst_seq");

            if (~uvm_config_db#(virtual ram_if)::get(this, "", "ram_vif", cfg.r_if)) begin
                `uvm_fatal(
                    "build_phase",
                    "Could not read virtual ram interface from the config db"
                );
            end

            cfg.is_active = UVM_ACTIVE;
            uvm_config_db#(ram_cfg)::set(this, "*", "ram_cfg", cfg);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            phase.raise_objection(this);
            `uvm_info("run_phase", "Reset sequence started.", UVM_NONE);
            rst_seq.start(env.agent.sqr);
            `uvm_info("run_phase", "Reset ssequence finished.", UVM_NONE);
            `uvm_info("run_phase", "Write sequence started.", UVM_NONE);
            write_seq.start(env.agent.sqr);
            `uvm_info("run_phase", "Write sequence finished.", UVM_NONE);
            `uvm_info("run_phase", "Read sequence started.", UVM_NONE);
            read_seq.start(env.agent.sqr);
            `uvm_info("run_phase", "Read sequence finished.", UVM_NONE);
            `uvm_info("run_phase", "Write read sequence started.", UVM_NONE);
            write_read_seq.start(env.agent.sqr);
            `uvm_info("run_phase", "Write read sequence finished.", UVM_NONE);
            phase.drop_objection(this);
        endtask
    endclass
endpackage

