module uart_tx
(
    input clk,
    input reset,
    input baud_tick,
    input tx_start,
    input [7:0] tx_data,

    output reg tx_serial,
    output reg tx_busy
);

reg [3:0] bit_index;
reg [7:0] data_reg;

reg [2:0] state;

localparam IDLE  = 0;
localparam START = 1;
localparam DATA  = 2;
localparam STOP  = 3;

always @(posedge clk or posedge reset)
begin
    if(reset)
    begin
        state <= IDLE;
        tx_serial <= 1;
        tx_busy <= 0;
        bit_index <= 0;
    end
    else
    begin
        case(state)

        IDLE:
        begin
            tx_serial <= 1;
            tx_busy <= 0;

            if(tx_start)
            begin
                data_reg <= tx_data;
                tx_busy <= 1;
                state <= START;
            end
        end

        START:
        begin
            if(baud_tick)
            begin
                tx_serial <= 0;
                bit_index <= 0;
                state <= DATA;
            end
        end

        DATA:
        begin
            if(baud_tick)
            begin
                tx_serial <= data_reg[bit_index];

                if(bit_index < 7)
                    bit_index <= bit_index + 1;
                else
                    state <= STOP;
            end
        end

        STOP:
        begin
            if(baud_tick)
            begin
                tx_serial <= 1;
                state <= IDLE;
            end
        end

        endcase
    end
end

endmodule

