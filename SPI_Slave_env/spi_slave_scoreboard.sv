package spi_slave_scoreboard;
    import spi_slave_seq_item::*;
    import spi_slave_cfg::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    class spi_slave_scoreboard extends uvm_component;
        `uvm_component_utils(spi_slave_scoreboard);

        integer error_count = 0;
        integer correct_count = 0;

        spi_slave_seq_item seq_item;
        uvm_analysis_export #(spi_slave_seq_item) analysis_export;
        uvm_tlm_analysis_fifo #(spi_slave_seq_item) analysis_fifo;
        spi_slave_cfg cfg;

        logic [9:0] rx_data_ref;
        logic       rx_valid_ref;
        logic       MISO_ref;
        logic       queue [$];
        logic       latched_tx_valid;
        integer     tx_counter;
        bit         address_ready;
        bit         rx_out_rdy;
        bit         miso_out_rdy;
        bit         operation_determined;
        operation_e current_operation;

        // pipeline registers
        logic [7:0] tx_data_reg;
        logic [7:0] tx_data_reg2;
        logic       tx_valid_reg;

        function new (string name="spi_slave_scoreboard", uvm_component parent=null);
            super.new(name, parent);
        endfunction

        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            analysis_export = new("analysis_export", this);
            analysis_fifo = new("analysis_fifo", this);
            if (!uvm_config_db#(spi_slave_cfg)::get(this, "", "spi_slave_cfg", cfg)) begin
                `uvm_fatal (
                    "build_phase",
                    "Could not read spi slave configuartion from the config db"
                );
            end
        endfunction

        function void connect_phase (uvm_phase phase);
            super.connect_phase(phase);
            analysis_export.connect(analysis_fifo.analysis_export);
        endfunction

        task run_phase (uvm_phase phase);
            super.run_phase(phase);
            forever begin
                analysis_fifo.get(seq_item);
                prepare_queue(seq_item);
                rx_ref_model(seq_item);
                miso_ref_model(seq_item);
                if (rx_out_rdy) begin
                    if (rx_data_ref === seq_item.rx_data && rx_valid_ref === seq_item.rx_valid) begin
                        correct_count++;
                    end
                    else begin
                        error_count++;
                        `uvm_error(
                            "run_phase",
                            $sformatf(
                                "%s expected rx_valid=%b rx_data=%10b",
                                seq_item.convert2string(),
                                rx_valid_ref,
                                rx_data_ref
                            )
                        );
                    end
                end
                if (miso_out_rdy) begin
                    if (MISO_ref === seq_item.MISO) begin
                        correct_count++;
                    end
                    else begin
                        error_count++;
                        `uvm_error(
                            "run_phase",
                            $sformatf(
                                "%s expected MISO=%b",
                                seq_item.convert2string(),
                                MISO_ref
                            )
                        );
                    end
                end
                rx_out_rdy   = 1'b0;
                miso_out_rdy = 1'b0;
            end
        endtask

        function void report_phase (uvm_phase phase);
            super.report_phase(phase);
            `uvm_info(
                "report_phase",
                $sformatf("No. correct testcases %d", correct_count),
                UVM_NONE
            );
            `uvm_info(
                "report_phase",
                $sformatf("No. incorrect testcases %d", error_count),
                UVM_NONE
            );
        endfunction

        function operation_e get_operation(spi_slave_seq_item seq_item);
            bit [2:0] operation_code = {queue[1], queue[2], queue[3]};
            if (operation_code == 3'b000) begin
                return WRITE_ADDRESS;
            end
            else if (operation_code == 3'b001) begin
                return WRITE_DATA;
            end
            else if (operation_code == 3'b110 || operation_code == 3'b111) begin
                if (address_ready) begin
                    return READ_DATA;
                end
                else begin
                    return READ_ADDRESS;
                end
            end
        endfunction

        function void prepare_queue (spi_slave_seq_item seq_item);
            if (!seq_item.rst_n || seq_item.SS_n) begin
                queue = {};
                operation_determined = 1'b0;
            end
            else begin
                queue.push_back(seq_item.MOSI);
                if (queue.size() <= 3) return;
                if (queue.size() == 4 && !operation_determined) begin
                    current_operation    = get_operation(seq_item);
                    operation_determined = 1'b1;
                end
            end
        endfunction

        function void rx_ref_model (spi_slave_seq_item seq_item);
            if (!seq_item.rst_n) begin
                rx_valid_ref = 1'b0;
                rx_data_ref  = 10'b0;
                address_ready = 1'b0;
                return;
            end
            rx_valid_ref = 1'b0;
            if (queue.size() != 13) return;
            rx_valid_ref = 1'b1;
            repeat(2) queue.pop_front();
            for (integer i = 9; i >= 0; i--)
                rx_data_ref[i] = queue.pop_front();
            if (current_operation == READ_ADDRESS)
                address_ready = 1'b1;
            rx_out_rdy = 1'b1;
        endfunction

        function void miso_ref_model (spi_slave_seq_item seq_item);
            if (!seq_item.rst_n) begin
                MISO_ref   = 1'b0;
                tx_counter = 8;
                address_ready = 1'b0;
                latched_tx_valid = 1'b0;
                return;
            end
            if (seq_item.SS_n) begin
                tx_counter = 8;
                latched_tx_valid = 1'b0;
                return;
            end
            if (!operation_determined || current_operation != READ_DATA) return;
            if (seq_item.tx_valid || latched_tx_valid) begin
                rx_valid_ref = 1'b0;
                latched_tx_valid = 1'b1;
                if (tx_counter >= 0 && tx_counter < 8) begin
                    MISO_ref = seq_item.tx_data[tx_counter];
                    tx_counter--;
                end
                else if (tx_counter >= 8) begin
                    tx_counter--;
                end
                if (tx_counter < 0) begin
                    address_ready = 1'b0;
                    latched_tx_valid = 1'b0;
                end
                miso_out_rdy = 1'b1;
            end
        endfunction
    endclass
endpackage

