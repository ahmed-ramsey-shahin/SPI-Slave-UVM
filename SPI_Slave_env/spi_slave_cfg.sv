package spi_slave_cfg;
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    class spi_slave_cfg extends uvm_object;
        `uvm_object_utils(spi_slave_cfg);

        virtual spi_slave_if    s_if;
        uvm_active_passive_enum is_active;

        function new (string name="spi_slave_cfg");
            super.new(name);
        endfunction
    endclass
endpackage

