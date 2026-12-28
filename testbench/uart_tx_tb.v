
`timescale 1ns/1ps

module uart_tx_tb;

reg clk;
reg rst;
reg tx_start;
reg [7:0] data_in;

wire tx;
wire tx_busy;
wire tx_done;

integer i;

uart_tx #(
    .CLK_FREQ(1000000),
    .BAUD_RATE(100000)
) uut (
    .clk(clk),
    .rst(rst),
    .tx_start(tx_start),
    .data_in(data_in),
    .tx(tx),
    .tx_busy(tx_busy),
    .tx_done(tx_done)
);

// Clock generation
initial begin
    $dumpfile("simulation/uart_tx.vcd");
    $dumpvars(0, uart_tx_tb);

    clk = 0;
    forever #5 clk = ~clk;
end

// Task to test one byte
task transmit_and_check;
    input [7:0] test_data;
    integer j;

    begin
        data_in = test_data;

        @(negedge clk);
        tx_start = 1;

        @(negedge clk);
        tx_start = 0;

        wait(tx_busy == 1);
        #1;

        if (tx !== 0)
            $fatal(1, "FAIL: Start bit incorrect");

        repeat(15) @(posedge clk);
        #1;

        if (tx !== test_data[0])
            $fatal(1, "FAIL: Data bit 0");

        for (j = 1; j < 8; j = j + 1) begin
            repeat(10) @(posedge clk);
            #1;

            if (tx !== test_data[j])
                $fatal(1, "FAIL: Data bit %0d", j);
        end

        repeat(10) @(posedge clk);
        #1;

        if (tx !== 1)
            $fatal(1, "FAIL: Stop bit");

        wait(tx_done == 1);
        #1;

        if (tx_busy !== 0)
            $fatal(1, "FAIL: Busy signal");

        $display("PASS: Data %h transmitted successfully",
                 test_data);
    end
endtask

// Main test sequence
initial begin

    rst = 1;
    tx_start = 0;
    data_in = 0;

    repeat(5) @(negedge clk);
    rst = 0;

    transmit_and_check(8'hA5);
transmit_and_check(8'h3C);
transmit_and_check(8'hF0);

// Reset functionality test
@(negedge clk);
data_in = 8'h55;
tx_start = 1;

@(negedge clk);
tx_start = 0;

wait(tx_busy == 1);

#1;
rst = 1;
#1;

if (tx_busy !== 0)
    $fatal(1, "FAIL: Reset did not clear busy");

if (tx !== 1)
    $fatal(1, "FAIL: Reset did not set TX idle");

if (tx_done !== 0)
    $fatal(1, "FAIL: TX done incorrect during reset");

repeat(2) @(negedge clk);
rst = 0;

$display("PASS: UART reset functionality");

$display("--------------------------------");
$display("ALL UART TESTS PASSED!");
$display("--------------------------------");

$finish;
    
end

endmodule
