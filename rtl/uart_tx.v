
module uart_tx #(
    parameter CLK_FREQ = 50000000,
    parameter BAUD_RATE = 9600
)(
    input wire clk,
    input wire rst,
    input wire tx_start,
    input wire [7:0] data_in,
    output reg tx,
    output reg tx_busy,
    output reg tx_done
);

localparam CLKS_PER_BIT = CLK_FREQ / BAUD_RATE;

reg [15:0] clk_count;
reg [3:0] bit_index;
reg [9:0] tx_frame;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        tx <= 1'b1;
        tx_busy <= 1'b0;
        tx_done <= 1'b0;
        clk_count <= 0;
        bit_index <= 0;
        tx_frame <= 10'b1111111111;
    end
    else begin
        tx_done <= 1'b0;

        if (!tx_busy && tx_start) begin
            tx_frame <= {1'b1, data_in, 1'b0};
            tx_busy <= 1'b1;
            clk_count <= 0;
            bit_index <= 0;
            tx <= 1'b0;
        end

        else if (tx_busy) begin
            if (clk_count < CLKS_PER_BIT - 1) begin
                clk_count <= clk_count + 1;
            end
            else begin
                clk_count <= 0;

                if (bit_index < 9) begin
                    bit_index <= bit_index + 1;
                    tx <= tx_frame[bit_index + 1];
                end
                else begin
                    tx <= 1'b1;
                    tx_busy <= 1'b0;
                    tx_done <= 1'b1;
                end
            end
        end
    end
end

endmodule
