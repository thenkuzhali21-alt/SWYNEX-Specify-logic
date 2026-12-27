
`timescale 1ns/1ps

module logic_specification_tb;

// ----------------------------------
// STEP 1: Declare input and output
// ----------------------------------

reg reset;
reg enable;
reg input_a;
reg input_b;

wire output_y;

integer i;
integer pass_count;
integer fail_count;


// ----------------------------------
// STEP 2: Instantiate the design
// ----------------------------------

logic_specification dut (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .output_y(output_y)
);


// ----------------------------------
// STEP 3: Input validation task
// ----------------------------------

task validate_inputs;
    input integer r;
    input integer e;
    input integer a;
    input integer b;

    begin
        if ((r < 0 || r > 1) ||
            (e < 0 || e > 1) ||
            (a < 0 || a > 1) ||
            (b < 0 || b > 1))
        begin
            $display("REJECT: Invalid or missing input");
        end
        else
        begin
            $display("ACCEPT: All inputs are valid");
        end
    end
endtask


// ----------------------------------
// STEP 4: Main simulation
// ----------------------------------

initial begin

    pass_count = 0;
    fail_count = 0;

    // Generate waveform
    $dumpfile("logic_specification.vcd");
    $dumpvars(0, logic_specification_tb);

    $display("--------------------------------------");
    $display(" VLSI TASK 1 - LOGIC VERIFICATION");
    $display("--------------------------------------");

    $display("R E A B | Y | RESULT");
    $display("----------------------------");

    // TEST ALL 16 COMBINATIONS

    for (i = 0; i < 16; i = i + 1)
    begin

        {reset, enable, input_a, input_b} = i;

        #10;

        if (output_y ===
            ((~reset) & enable & input_a & input_b))
        begin
            $display("%b %b %b %b | %b | PASS",
                     reset, enable, input_a, input_b, output_y);
            pass_count = pass_count + 1;
        end
        else
        begin
            $display("%b %b %b %b | %b | FAIL",
                     reset, enable, input_a, input_b, output_y);
            fail_count = fail_count + 1;
        end

    end


    // ----------------------------------
    // VALIDATION TEST 1: NORMAL INPUT
    // ----------------------------------

    $display("\nTEST 1: NORMAL INPUT");

    reset = 0;
    enable = 1;
    input_a = 1;
    input_b = 1;

    #10;

    if (output_y === 1'b1)
        $display("PASS: Output is 1 as expected");
    else
        $display("FAIL: Incorrect output");


    // ----------------------------------
    // VALIDATION TEST 2: MISSING INPUT
    // ----------------------------------

    $display("\nTEST 2: MISSING INPUT");

    validate_inputs(0, 1, 1, -1);


    // ----------------------------------
    // VALIDATION TEST 3: INVALID INPUT
    // ----------------------------------

    $display("\nTEST 3: CONSTRAINT VIOLATION");

    validate_inputs(0, 1, 2, 1);


    // ----------------------------------
    // STEP 5: FINAL SUMMARY
    // ----------------------------------

    $display("\n--------------------------------------");
    $display("FUNCTIONAL VERIFICATION SUMMARY");
    $display("--------------------------------------");

    $display("Total combinations tested: 16");
    $display("Passed: %0d", pass_count);
    $display("Failed: %0d", fail_count);

    if (fail_count == 0)
        $display("OVERALL RESULT: PASS");
    else
        $display("OVERALL RESULT: FAIL");

    $display("--------------------------------------");

    #10;
    $finish;

end

endmodule
