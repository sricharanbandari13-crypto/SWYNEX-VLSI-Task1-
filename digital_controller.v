// SWYNEX VLSI Internship - Task 1: Specify Logic
// Digital controller: Y = ~reset & enable & input_a & input_b
// Synchronous, active-HIGH reset; output updates on rising clock edge.

module digital_controller (
    input  wire clk,
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output reg  output_y
);

    always @(posedge clk) begin
        // Exact decode: only 0,1,1,1 produces a HIGH output.
        // In simulation, unknown input values take the default LOW path.
        case ({reset, enable, input_a, input_b})
            4'b0111: output_y <= 1'b1;
            default: output_y <= 1'b0;
        endcase
    end

endmodule
