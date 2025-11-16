module SLAVE (MOSI,MISO,SS_n,clk,rst_n,rx_data,rx_valid,tx_data,tx_valid);

localparam IDLE      = 3'b000;
localparam WRITE     = 3'b001;
localparam CHK_CMD   = 3'b010;
localparam READ_ADD  = 3'b011;
localparam READ_DATA = 3'b100;

input            MOSI, clk, rst_n, SS_n, tx_valid;
input      [7:0] tx_data;
output reg [9:0] rx_data;
output reg       rx_valid, MISO;

reg [3:0] counter;
reg       received_address;

reg [2:0] cs, ns;
reg       tx_valid_reg;

always @(posedge clk) begin
    if (~rst_n) begin
        cs <= IDLE;
    end
    else begin
        cs <= ns;
    end
end

always @(*) begin
    case (cs)
        IDLE : begin
            if (SS_n)
                ns = IDLE;
            else
                ns = CHK_CMD;
        end
        CHK_CMD : begin
            if (SS_n)
                ns = IDLE;
            else begin
                if (~MOSI)
                    ns = WRITE;
                else begin
                    // BUG: the next state of the FSM went to READ_ADD if the received_address
                    // flag was high
                    if (~received_address) 
                        ns = READ_ADD; 
                    else
                        ns = READ_DATA;
                end
            end
        end
        WRITE : begin
            if (SS_n)
                ns = IDLE;
            else
                ns = WRITE;
        end
        READ_ADD : begin
            if (SS_n)
                ns = IDLE;
            else
                ns = READ_ADD;
        end
        READ_DATA : begin
            if (SS_n)
                ns = IDLE;
            else
                ns = READ_DATA;
        end
        default:;
    endcase
end

always @(posedge clk) begin
    if (~rst_n) begin 
        counter <= 0;
        rx_data <= 0;
        rx_valid <= 0;
        received_address <= 0;
        MISO <= 0;
        tx_valid_reg <= 1'b0;
    end
    else begin
        case (cs)
            IDLE : begin
                rx_valid <= 0;
                tx_valid_reg <= 1'b0;
            end
            CHK_CMD : begin
                counter <= 10;
            end
            WRITE : begin
                if (counter > 0) begin
                    rx_data[counter-1] <= MOSI;
                    counter <= counter - 1;
                end
                else begin
                    rx_valid <= 1;
                end
            end
            READ_ADD : begin
                if (counter > 0) begin
                    rx_data[counter-1] <= MOSI;
                    counter <= counter - 1;
                end
                else begin
                    rx_valid <= 1;
                    received_address <= 1;
                end
            end
            READ_DATA : begin
                if (tx_valid || tx_valid_reg) begin
                    rx_valid <= 0;
                    tx_valid_reg <= 1'b1;
                    if (counter > 0 && counter < 9) begin
                        MISO <= tx_data[counter-1];
                        counter <= counter - 1;
                    end
                    else if (counter <= 9) begin
                        counter <= counter - 1;
                    end
                    else begin
                        received_address <= 0;
                        tx_valid_reg <= 1'b0;
                    end
                end
                else begin
                    if (counter > 0) begin
                        rx_data[counter-1] <= MOSI;
                        counter <= counter - 1;
                    end
                    else begin
                        rx_valid <= 1;
                        counter <= 9;
                    end
                end
            end
            default:;
        endcase
    end
end

`ifdef SIM
    property idle_p;
        @(posedge clk) disable iff (~rst_n) (cs == IDLE && !SS_n) |=> (cs == CHK_CMD);
    endproperty

    property chk_cmd_p;
        @(posedge clk) disable iff (~rst_n) (cs == CHK_CMD && !SS_n) |=>
            (cs == WRITE || cs == READ_DATA || cs == READ_ADD);
    endproperty

    property write_p;
        @(posedge clk) disable iff (~rst_n) (cs == WRITE && !SS_n) |=> (cs == IDLE) [->1];
    endproperty

    property read_add_p;
        @(posedge clk) disable iff (~rst_n) (cs == READ_ADD && !SS_n) |=> (cs == IDLE) [->1];
    endproperty

    property read_data_p;
        @(posedge clk) disable iff (~rst_n) (cs == READ_DATA && !SS_n) |=> (cs == IDLE) [->1];
    endproperty

    assert property (idle_p);
    cover  property (idle_p);

    assert property (chk_cmd_p);
    cover  property (chk_cmd_p);

    assert property (write_p);
    cover  property (write_p);

    assert property (read_add_p);
    cover  property (read_add_p);

    assert property (read_data_p);
    cover  property (read_data_p);
`endif
endmodule

