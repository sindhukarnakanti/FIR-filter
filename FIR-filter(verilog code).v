module fir_filter (
    input clk,
    input rst,
    input signed [7:0] x_in,
    output reg signed [15:0] y_out
);

    // Coefficients
    reg signed [7:0] h0 = 1;
    reg signed [7:0] h1 = 2;
    reg signed [7:0] h2 = 2;
    reg signed [7:0] h3 = 1;

    // Shift registers (delays)
    reg signed [7:0] x0, x1, x2, x3;

    always @(posedge clk) begin
        if (rst) begin
            x0 <= 0; x1 <= 0; x2 <= 0; x3 <= 0;
            y_out <= 0;
        end else begin
            // Shift input samples
            x3 <= x2;
            x2 <= x1;
            x1 <= x0;
            x0 <= x_in;

            // FIR equation
            y_out <= (h0 * x0) +
                     (h1 * x1) +
                     (h2 * x2) +
                     (h3 * x3);
        end
    end

endmodule