
module tb_fir;

    reg clk;
    reg rst;
    reg signed [7:0] x_in;
    wire signed [15:0] y_out;

    // Instantiate FIR filter
    fir_filter uut (
        .clk(clk),
        .rst(rst),
        .x_in(x_in),
        .y_out(y_out)
    );

    // Clock generation (10ns period)
    always #5 clk = ~clk;

    initial begin
        $dumpfile("fir.vcd");   // For waveform
        $dumpvars(0, tb_fir);

        clk = 0;
        rst = 1;
        x_in = 0;

        #10 rst = 0;

        // Apply input sequence
        #10 x_in = 1;
        #10 x_in = 2;
        #10 x_in = 3;
        #10 x_in = 4;
        #10 x_in = 5;
        #10 x_in = 6;
        #10 x_in = 7;
        #10 x_in = 8;

        #50 $finish;
    end

endmodule