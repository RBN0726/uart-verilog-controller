module uart_rx
(
    input clk,
    input reset,
    input baud_tick,
    input rx_serial,

    output reg [7:0] rx_data,
    output reg rx_done
);

reg [3:0] bit_index;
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
        bit_index <= 0;
        rx_done <= 0;
    end
    else
    begin
        case(state)

        IDLE:
        begin
            rx_done <= 0;

            if(rx_serial == 0)
                state <= START;
        end

        START:
        begin
            if(baud_tick)
            begin
                bit_index <= 0;
                state <= DATA;
            end
        end

        DATA:
        begin
            if(baud_tick)
            begin
                rx_data[bit_index] <= rx_serial;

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
                rx_done <= 1;
                state <= IDLE;
            end
        end

        endcase
    end
end

endmodule

