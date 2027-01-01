`timescale 1ns/1ps
// controller.v : Task 02 - small synthesizable logic module (synthetic practice case)
// Spec (from Task 01): y = (NOT reset) AND enable AND input_a AND input_b
// Clocking: single clock, y registered on rising edge of clk.
// Reset: synchronous, active-high, has priority over enable.
module controller (
    input  wire clk,
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output reg  y
);
    always @(posedge clk) begin
        if (reset)
            y <= 1'b0;                          // reset wins over everything
        else
            y <= enable & input_a & input_b;    // enable=0 forces y=0
    end
endmodule
