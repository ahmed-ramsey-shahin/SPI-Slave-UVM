package ram_seq_item;
    import ram_shared_pkg::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    class ram_seq_item extends uvm_sequence_item;
        `uvm_object_utils(ram_seq_item);

        // sequence item fields
        rand logic       rx_valid;
        rand logic       rst;
        logic      [9:0] din;
        logic      [7:0] dout;
        logic            tx_valid;

        // processing fields
        rand operation_e       operation;
        rand logic       [7:0] data;

        // static fields
        static operation_e prev_operation = READ_DATA;

        constraint rst_c {
            rst dist {1'b0:=2, 1'b1:=98};
        }

        constraint read_only_seq_c {
            if (prev_operation == READ_ADDRESS) {
                operation == READ_DATA;
            } else {
                operation == READ_ADDRESS;
            }
        }

        constraint write_only_seq_c {
            operation inside {WRITE_ADDRESS, WRITE_DATA};
        }

        constraint rx_valid_c {
            rx_valid dist {1'b0:=5, 1'b1:=95};
        }

        constraint operation_c {
            if (prev_operation == WRITE_ADDRESS) {
                operation inside {WRITE_ADDRESS, WRITE_DATA};
            } else if (prev_operation == READ_ADDRESS) {
                operation == READ_DATA;
            } else if (prev_operation == WRITE_DATA) {
                operation dist {READ_ADDRESS:=60, WRITE_ADDRESS:=40};
            } else if (prev_operation == READ_DATA) {
                operation dist {READ_ADDRESS:=40, WRITE_ADDRESS:=60};
            }
        }

        function new (string name="ram_seq_item");
            super.new(name);
        endfunction

        function void post_randomize ();
            `uvm_info(
                "post_randomize",
                convert2string_internal(),
                UVM_HIGH
            );
            din = {operation, data};
            prev_operation = operation;
        endfunction

        function string convert2string_internal ();
            return $sformatf(
                "prev_operation=%13s operation=%13s data=2%h",
                prev_operation, operation,
                data
            );
        endfunction

        function string convert2string_stim ();
            return $sformatf(
                "rst = %1b, rx_valid = %1b, din = %10b",
                rst, rx_valid, din
            );
        endfunction

        function string convert2string ();
            return $sformatf(
                "%s %s, tx_valid = %1b, dout = %8b",
                super.convert2string(),
                this.convert2string_stim(),
                tx_valid,
                dout
            );
        endfunction
    endclass
endpackage

