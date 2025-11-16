package spi_wrapper_env;
    import spi_wrapper_agent::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    class spi_wrapper_env extends uvm_env;
        `uvm_component_utils(spi_wrapper_env);

        spi_wrapper_agent agent;

        function new (string name="spi_wrapper_env", uvm_component parent=null);
            super.new(name, parent);
        endfunction

        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            agent = spi_wrapper_agent::type_id::create("agent", this);
        endfunction
    endclass
endpackage

