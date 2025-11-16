interface ram_if (input clk);
    logic [9:0] din;
    logic       rst;
    logic       rx_valid;
    logic [7:0] dout;
    logic       tx_valid;
endinterface

