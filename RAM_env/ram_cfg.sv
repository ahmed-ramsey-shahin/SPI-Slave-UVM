package ram_cfg;
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    class ram_cfg extends uvm_object;
        `uvm_object_utils(ram_cfg);

        virtual ram_if          r_if;
        uvm_active_passive_enum is_active;

        function new (string name="ram_cfg");
            super.new(name);
        endfunction
    endclass
endpackage

