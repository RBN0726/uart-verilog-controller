`timescale 1ns/1ps

module uart_tb;

reg clk;
reg reset;
reg rx_serial;

wire tx_serial;

/* Instantiate Top Module */

uart_top uut (
    .clk(clk),
    .reset(reset),
    .rx_serial(rx_serial),
    .tx_serial(tx_serial)
);

/* Clock Generation */

always #10 clk = ~clk;

/* Test Procedure */

initial begin

    $dumpfile("uart_wave.vcd");
    $dumpvars(0, uart_tb);

    clk = 0;
    reset = 1;
    rx_serial = 1;

    #100
    reset = 0;

    /* Start bit */
    #8680 rx_serial = 0;

    /* Data bits */
    #8680 rx_serial = 1;
    #8680 rx_serial = 0;
    #8680 rx_serial = 1;
    #8680 rx_serial = 0;
    #8680 rx_serial = 1;
    #8680 rx_serial = 0;
    #8680 rx_serial = 1;
    #8680 rx_serial = 0;

    /* Stop bit */
    #8680 rx_serial = 1;

    #20000 $finish;

end

endmodule

