package spi_wrapper_cfg;
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    class spi_wrapper_cfg extends uvm_object;
        `uvm_object_utils(spi_wrapper_cfg);

        virtual spi_wrapper_if  w_if;
        uvm_active_passive_enum is_active;

        function new (string name="spi_wrapper_cfg");
            super.new(name);
        endfunction
    endclass
endpackage

