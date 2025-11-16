package spi_slave_env;
    import spi_slave_agent::*;
    import spi_slave_scoreboard::*;
    import spi_slave_coverage::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    class spi_slave_env extends uvm_env;
        `uvm_component_utils(spi_slave_env);

        spi_slave_agent agent;
        spi_slave_scoreboard scoreboard;
        spi_slave_coverage coverage;

        function new (string name="spi_slave_env", uvm_component parent=null);
            super.new(name, parent);
        endfunction

        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            scoreboard = spi_slave_scoreboard::type_id::create("scoreboard", this);
            coverage   = spi_slave_coverage::type_id::create("coverage", this);
            agent      = spi_slave_agent::type_id::create("agent", this);
        endfunction

        function void connect_phase (uvm_phase phase);
            super.connect_phase(phase);
            agent.analysis_port.connect(scoreboard.analysis_export);
            agent.analysis_port.connect(coverage.analysis_export);
        endfunction
    endclass
endpackage

