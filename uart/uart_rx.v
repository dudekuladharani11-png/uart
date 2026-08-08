module uart_rx(
    input clk,
    input rst,
    input rx,
    output reg [7:0] rx_data,
    output reg rx_done
);

parameter CLKS_PER_BIT = 8;

reg [3:0] clk_count;
reg [3:0] bit_index;
reg [1:0] state;

localparam IDLE=0, DATA=1, STOP=2;

always @(posedge clk or posedge rst) begin

    if(rst) begin
        state <= IDLE;
        rx_done <= 0;
        bit_index <= 0;
        clk_count <= 0;
    end

    else begin

        case(state)

        IDLE:
        begin
            rx_done <= 0;
            if(rx == 0) begin
                clk_count <= 0;
                bit_index <= 0;
                state <= DATA;
            end
        end

        DATA:
        begin
            if(clk_count == CLKS_PER_BIT-1) begin
                clk_count <= 0;
                rx_data[bit_index] <= rx;

                if(bit_index == 7)
                    state <= STOP;
                else
                    bit_index <= bit_index + 1;
            end
            else
                clk_count <= clk_count + 1;
        end

        STOP:
        begin
            rx_done <= 1;
            state <= IDLE;
        end

        endcase

    end

end

endmodule