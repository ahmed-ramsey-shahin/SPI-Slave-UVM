package spi_wrapper_seq_item;
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    typedef enum logic [2:0] {
        WRITE_ADDRESS=3'b000,
        WRITE_DATA=3'b001,
        READ_ADDRESS=3'b110,
        READ_DATA=3'b111
    } operation_e;

    class spi_wrapper_seq_item extends uvm_sequence_item;
        `uvm_object_utils(spi_wrapper_seq_item);

        // sequence item variables
        rand logic            rst_n;
        logic                 MOSI;
        logic                 SS_n;
        logic                 MISO;

        // processing variables
        rand operation_e operation;
        rand logic [7:0] data;
        integer          counter;
        bit              did_rst;
        bit              read_only;
        bit              write_only;
        bit              write_read;

        // static variables
        static operation_e prev_operation = READ_DATA;

        constraint rst_c {
            rst_n dist {1'b0:=1, 1'b1:=99};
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

        function new (string name="spi_wrapper_seq_item");
            super.new(name);
            counter = 0;
            did_rst = 1;
        endfunction

        function void post_randomize ();
            bit valid_address = 1'b1;
            prev_operation = operation;
            operation.rand_mode(0);
            data.rand_mode(0);
            write_only_seq_c.constraint_mode(0);
            read_only_seq_c.constraint_mode(0);
            operation_c.constraint_mode(0);
            if (counter == 0) begin
                `uvm_info(
                    "post_randomize",
                    convert2string_internal(),
                    UVM_HIGH
                );
            end
            if (~rst_n) begin
                counter = 0;
                operation.rand_mode(1);
                data.rand_mode(1);
                change_constraint_mode();
                SS_n = $urandom;
                did_rst = 1'b1;
                return;
            end
            else if (operation == READ_DATA) begin
                if ((counter > 0 && counter % 23 == 0) || did_rst) begin
                    SS_n = 1'b1;
                    counter = 0;
                    operation.rand_mode(1);
                    data.rand_mode(1);
                    change_constraint_mode();
                end
                else begin
                    SS_n = 1'b0;
                    counter++;
                end
            end
            else begin
                if ((counter > 0 && counter % 13 == 0) || did_rst) begin
                    SS_n = 1'b1;
                    counter = 0;
                    operation.rand_mode(1);
                    data.rand_mode(1);
                    change_constraint_mode();
                end
                else begin
                    SS_n = 1'b0;
                    counter++;
                end
            end
            if (counter > 1 && counter < 13) begin
                MOSI = {operation, data}[12 - counter];
            end
            else begin
                MOSI = $urandom;
            end
            did_rst = 1'b0;
        endfunction

        function void change_constraint_mode ();
            if (read_only) begin
                read_only_seq_c.constraint_mode(1);
                write_only_seq_c.constraint_mode(0);
                operation_c.constraint_mode(0);
            end
            else if (write_only) begin
                write_only_seq_c.constraint_mode(1);
                read_only_seq_c.constraint_mode(0);
                operation_c.constraint_mode(0);
            end
            else if (write_read) begin
                operation_c.constraint_mode(1);
                write_only_seq_c.constraint_mode(0);
                read_only_seq_c.constraint_mode(0);
            end
        endfunction

        function string convert2string_internal ();
            return $sformatf(
                "%s operation=%13s counter=%2d data=%8b",
                convert2string_stim(),
                operation, counter, data
            );
        endfunction

        function string convert2string_stim ();
            return $sformatf(
                "%s rst_n=%b SS_n=%b MOSI=%b",
                super.convert2string(),
                rst_n,
                SS_n,
                MOSI
            );
        endfunction

        function string convert2string ();
            return $sformatf(
                "%s MISO=%b",
                this.convert2string_stim(),
                MISO
            );
        endfunction

        function void copy(spi_wrapper_seq_item seq_item);
            this.rst_n     = seq_item.rst_n;
            this.MOSI      = seq_item.MOSI;
            this.SS_n      = seq_item.SS_n;
            this.MISO      = seq_item.MISO;
        endfunction
    endclass
endpackage

