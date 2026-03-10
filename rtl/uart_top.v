module uart_top
(
    input clk,
    input reset,

    input rx_serial,
    output tx_serial
);

wire baud_tick;

wire [7:0] rx_data;
wire rx_done;

reg tx_start;
reg [7:0] tx_data;

wire tx_busy;

/* Baud Generator */

baud_generator baud_gen (
    .clk(clk),
    .reset(reset),
    .baud_tick(baud_tick)
);

/* UART Receiver */

uart_rx receiver (
    .clk(clk),
    .reset(reset),
    .baud_tick(baud_tick),
    .rx_serial(rx_serial),
    .rx_data(rx_data),
    .rx_done(rx_done)
);

/* UART Transmitter */

uart_tx transmitter (
    .clk(clk),
    .reset(reset),
    .baud_tick(baud_tick),
    .tx_start(tx_start),
    .tx_data(tx_data),
    .tx_serial(tx_serial),
    .tx_busy(tx_busy)
);

/* Simple Echo Logic */

always @(posedge clk or posedge reset)
begin
    if(reset)
    begin
        tx_start <= 0;
        tx_data <= 0;
    end
    else
    begin
        if(rx_done)
        begin
            tx_data <= rx_data;
            tx_start <= 1;
        end
        else
        begin
            tx_start <= 0;
        end
    end
end

endmodule

