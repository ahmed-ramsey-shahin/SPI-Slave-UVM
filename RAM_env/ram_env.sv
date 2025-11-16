package ram_env;
    import ram_agent::*;
    import ram_scoreboard::*;
    import ram_coverage::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    class ram_env extends uvm_env;
        `uvm_component_utils(ram_env);

        ram_scoreboard scoreboard;
        ram_agent      agent;
        ram_coverage   coverage;

        function new (string name="ram_env", uvm_component parent=null);
            super.new(name, parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            scoreboard = ram_scoreboard::type_id::create("scoreboard", this);
            agent      = ram_agent::type_id::create("agent", this);
            coverage   = ram_coverage::type_id::create("coverage", this);
        endfunction

        function void connect_phase (uvm_phase phase);
            super.connect_phase(phase);
            agent.analysis_port.connect(scoreboard.analysis_export);
            agent.analysis_port.connect(coverage.analysis_export);
        endfunction
    endclass
endpackage

