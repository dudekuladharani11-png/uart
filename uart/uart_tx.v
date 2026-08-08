module uart_tx(
    input clk,
    input rst,
    input tx_start,
    input [7:0] tx_data,
    output reg tx,
    output reg tx_busy
);

parameter CLKS_PER_BIT = 8;

reg [3:0] bit_index;
reg [7:0] data_reg;
reg [3:0] clk_count;
reg [1:0] state;

localparam IDLE  = 2'b00;
localparam START = 2'b01;
localparam DATA  = 2'b10;
localparam STOP  = 2'b11;

always @(posedge clk or posedge rst) begin

    if(rst) begin
        tx <= 1'b1;
        tx_busy <= 0;
        state <= IDLE;
        bit_index <= 0;
        clk_count <= 0;
    end

    else begin

        case(state)

        IDLE:
        begin
            tx <= 1'b1;
            tx_busy <= 0;

            if(tx_start) begin
                tx_busy <= 1;
                data_reg <= tx_data;
                state <= START;
                clk_count <= 0;
            end
        end

        START:
        begin
            tx <= 0;
            if(clk_count == CLKS_PER_BIT-1) begin
                clk_count <= 0;
                state <= DATA;
            end
            else
                clk_count <= clk_count + 1;
        end

        DATA:
        begin
            tx <= data_reg[bit_index];

            if(clk_count == CLKS_PER_BIT-1) begin

                clk_count <= 0;

                if(bit_index == 7) begin
                    bit_index <= 0;
                    state <= STOP;
                end
                else
                    bit_index <= bit_index + 1;

            end
            else
                clk_count <= clk_count + 1;

        end

        STOP:
        begin
            tx <= 1;

            if(clk_count == CLKS_PER_BIT-1) begin
                clk_count <= 0;
                state <= IDLE;
            end
            else
                clk_count <= clk_count + 1;
        end

        endcase

    end

end

endmodule