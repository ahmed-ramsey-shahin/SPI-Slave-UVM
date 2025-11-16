package ram_scoreboard;
    import ram_shared_pkg::*;
    import ram_seq_item::*;
    import ram_cfg::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    class ram_scoreboard extends uvm_scoreboard;
        `uvm_component_utils(ram_scoreboard);

        integer error_count   = 0;
        integer correct_count = 0;

        uvm_analysis_export   #(ram_seq_item) analysis_export;
        uvm_tlm_analysis_fifo #(ram_seq_item) analysis_fifo;
        ram_seq_item                          seq_item;
        ram_cfg                               cfg;

        logic [7:0] dout_ref;
        logic       tx_valid_ref;
        logic [7:0] rd_address;
        logic [7:0] wr_address;
        logic [7:0] mem [255:0];

        // pipeline registers
        logic [9:0] din_reg;
        logic       rx_valid_reg;

        function new (string name="ram_scoreboard", uvm_component parent=null);
            super.new(name, parent);
        endfunction

        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            analysis_export = new("analysis_export", this);
            analysis_fifo   = new("analysis_fifo", this);
            if (!uvm_config_db#(ram_cfg)::get(this, "", "ram_cfg", cfg)) begin
                `uvm_fatal("build_phase", "Could not read ram configuartion from the config db");
            end
        endfunction

        function void connect_phase (uvm_phase phase);
            super.connect_phase(phase);
            analysis_export.connect(analysis_fifo.analysis_export);
        endfunction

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

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            forever begin
                analysis_fifo.get(seq_item);
                if (cfg.is_active == UVM_PASSIVE) begin
                    din_reg <= seq_item.din;
                    rx_valid_reg <= seq_item.rx_valid;
                    if (!seq_item.rst) begin
                        din_reg = 10'b0;
                        rx_valid_reg = 1'b0;
                    end
                    seq_item.din = din_reg;
                    seq_item.rx_valid = rx_valid_reg;
                end
                ref_model(seq_item);
                if (seq_item.tx_valid === tx_valid_ref && seq_item.dout === dout_ref) begin
                    correct_count++;
                end
                else begin
                    error_count++;
                    `uvm_error(
                        "run_phase",
                        $sformatf(
                            "%s, expected tx_valid = %1b, dout = %8b",
                            seq_item.convert2string(),
                            tx_valid_ref,
                            dout_ref
                        )
                    );
                end
            end
        endtask

        task ref_model (ram_seq_item seq_item);
            operation_e       operation;
            logic       [7:0] data;
            if (~seq_item.rst) begin
                tx_valid_ref    = 1'b0;
                dout_ref        = 8'h00;
                wr_address      = 8'h0;
                rd_address      = 8'h0;
            end
            else begin
                operation = operation_e'(seq_item.din[9:8]);
                data      = seq_item.din[7:0];
                if (seq_item.rx_valid) begin
                    if (operation == WRITE_ADDRESS) begin
                        wr_address = data;
                    end
                    else if (operation == WRITE_DATA) begin
                        mem[wr_address] = data;
                    end
                    else if (operation == READ_ADDRESS) begin
                        rd_address = data;
                    end
                    else if (operation == READ_DATA) begin
                        dout_ref = mem[rd_address];
                    end
                end
                tx_valid_ref = (operation == READ_DATA && seq_item.rx_valid);
            end
        endtask
    endclass
endpackage

