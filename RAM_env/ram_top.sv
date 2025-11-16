import ram_test::*;
import uvm_pkg::*;
`include "uvm_macros.svh";

module ram_top;
    bit clk;

    // Clock generation
    always #5 clk = ~clk;

    // Interface Instantiation
    ram_if ram_if_instance (clk);

    // DUT Instantiation
    RAM ram (
        .clk(ram_if_instance.clk),
        .din(ram_if_instance.din),
        .dout(ram_if_instance.dout),
        .rx_valid(ram_if_instance.rx_valid),
        .tx_valid(ram_if_instance.tx_valid),
        .rst_n(ram_if_instance.rst)
    );

    // SVA binding
    bind ram ram_sva ram_sva_inst (
        .clk(ram_if_instance.clk),
        .din(ram_if_instance.din),
        .dout(ram_if_instance.dout),
        .rx_valid(ram_if_instance.rx_valid),
        .tx_valid(ram_if_instance.tx_valid),
        .rst_n(ram_if_instance.rst)
    );

    initial begin
        uvm_config_db#(virtual ram_if)::set(null, "uvm_test_top", "ram_vif", ram_if_instance);
        run_test("ram_test");
    end
endmodule

