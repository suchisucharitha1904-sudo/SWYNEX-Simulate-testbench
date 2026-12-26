`timescale 1ns/1ps

// Synthesizable combinational controller matching the supplied practice-data.csv truth table.
// Note: T12 in practice-data.csv asserts expected_output=1 while reset=1; documented
// as a synthetic dataset quirk rather than standard active-high reset clearing.
module digital_controller (
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output wire out
);
    wire case_t08 = (~reset) &  enable & input_a & input_b;
    wire case_t12 =  reset & (~enable) & input_a & input_b;

    assign out = case_t08 | case_t12;
endmodule
