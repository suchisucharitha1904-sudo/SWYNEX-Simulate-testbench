`timescale 1ns/1ps

module tb_digital_controller;
    reg  reset;
    reg  enable;
    reg  input_a;
    reg  input_b;
    reg  expected_csv;
    wire out;

    digital_controller dut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .out(out)
    );

    integer i;
    reg [4:0] table_data [0:15]; // {reset, enable, input_a, input_b, expected_output}

    initial begin
        // Exact rows from practice-data (3).csv (T01 to T16)
        table_data[0]  = 5'b00000; // T01
        table_data[1]  = 5'b00010; // T02
        table_data[2]  = 5'b00100; // T03
        table_data[3]  = 5'b00110; // T04
        table_data[4]  = 5'b01000; // T05
        table_data[5]  = 5'b01010; // T06
        table_data[6]  = 5'b01100; // T07
        table_data[7]  = 5'b01111; // T08
        table_data[8]  = 5'b10000; // T09
        table_data[9]  = 5'b10010; // T10
        table_data[10] = 5'b10100; // T11
        table_data[11] = 5'b10110; // T12
        table_data[12] = 5'b11000; // T13
        table_data[13] = 5'b11010; // T14
        table_data[14] = 5'b11100; // T15
        table_data[15] = 5'b11110; // T16

        $dumpfile("dump.vcd");
        $dumpvars(0, tb_digital_controller);

        $display("case_id,reset,enable,input_a,input_b,expected,observed,result");
        for (i = 0; i < 16; i = i + 1) begin
            {reset, enable, input_a, input_b, expected_csv} = table_data[i];
            #1;
            $display("T%02d,%b,%b,%b,%b,%b,%b,%s",
                     i + 1, reset, enable, input_a, input_b, expected_csv, out,
                     (out === expected_csv) ? "MATCH" : "MISMATCH");
        end

        // Missing/unknown input check (no silent 0 fill)
        {reset, enable, input_a, input_b, expected_csv} = 5'b01x1x;
        #1;
        $display("SYN_MISSING,%b,%b,%b,%b,%b,%b,%s",
                 reset, enable, input_a, input_b, expected_csv, out,
                 (out === 1'bx) ? "X_PROPAGATED" : "CHECK");

        #1;
        $finish;
    end
endmodule