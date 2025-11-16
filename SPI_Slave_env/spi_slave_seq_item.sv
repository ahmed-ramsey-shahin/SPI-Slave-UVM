package spi_slave_seq_item;
    import spi_slave_shared_pkg::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    typedef enum logic [2:0] {
        WRITE_ADDRESS=3'b000,
        WRITE_DATA=3'b001,
        READ_ADDRESS=3'b110,
        READ_DATA=3'b111
    } operation_e;

    class spi_slave_seq_item extends uvm_sequence_item;
        `uvm_object_utils(spi_slave_seq_item);

        // sequence item variables
        rand logic            rst_n;
        rand logic      [7:0] tx_data;
        logic                 tx_valid;
        logic                 MOSI;
        logic                 SS_n;
        logic           [9:0] rx_data;
        logic                 rx_valid;
        logic                 MISO;

        // processing variables
        rand operation_e operation;
        rand logic [7:0] data;
        integer          counter;
        bit              did_rst;

        constraint rst_n_c {
            rst_n dist {1'b0:=2, 1'b1:=98};
        }

        function new (string name="spi_slave_seq_item");
            super.new(name);
            counter = 0;
            did_rst = 1;
        endfunction

        function void post_randomize ();
            operation.rand_mode(0);
            data.rand_mode(0);
            tx_data.rand_mode(0);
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
                tx_data.rand_mode(1);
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
                    tx_data.rand_mode(1);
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
                    tx_data.rand_mode(1);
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
            if (counter == 14 && operation == READ_DATA) begin
                tx_valid = 1'b1;
            end
            else begin
                tx_valid = 1'b0;
            end
            did_rst = 1'b0;
        endfunction

        function string convert2string_stim ();
            return $sformatf(
                "rst_n=%1b SS_n=%1b MOSI=%1b tx_valid=%1b tx_data=%8b",
                rst_n, SS_n, MOSI, tx_valid, tx_data
            );
        endfunction

        function string convert2string_internal ();
            return $sformatf(
                "%s operation=%13s counter=%2d data=%8b",
                convert2string_stim(),
                operation, counter, data
            );
        endfunction

        function string convert2string ();
            return $sformatf(
                "%s %s MISO=%1b rx_valid=%1b rx_data=%10b",
                super.convert2string(),
                convert2string_stim(),
                MISO, rx_valid, rx_data
            );
        endfunction

        function void copy(spi_slave_seq_item seq_item);
            this.rst_n     = seq_item.rst_n;
            this.tx_valid  = seq_item.tx_valid;
            this.tx_data   = seq_item.tx_data;
            this.MOSI      = seq_item.MOSI;
            this.SS_n      = seq_item.SS_n;
            this.rx_data   = seq_item.rx_data;
            this.rx_valid  = seq_item.rx_valid;
            this.MISO      = seq_item.MISO;
        endfunction
    endclass
endpackage

