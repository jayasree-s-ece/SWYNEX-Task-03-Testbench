
module controller_tb;

reg reset;
reg enable;
reg input_a;
reg input_b;

wire Y;
reg expected;

integer i;

controller uut (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .Y(Y)
);

initial begin

    $display("Reset Enable A B | Expected Observed Result");

    for (i = 0; i < 16; i = i + 1) begin

        {reset, enable, input_a, input_b} = i;

        case (i)
            7: expected = 1'b1;
            default: expected = 1'b0;
        endcase

        #10;

        if (Y === expected)
            $display("%b %b %b %b | %b        %b        PASS",
                     reset, enable, input_a, input_b, expected, Y);
        else
            $display("%b %b %b %b | %b        %b        FAIL",
                     reset, enable, input_a, input_b, expected, Y);

    end
    
    // T02: Missing or unknown input
    reset = 0;
    enable = 1;
    input_a = 1'bx;
    input_b = 1;

    expected = 1'bx;

    #10;

    if (Y === expected)
        $display("T02 Missing input | Expected: X | Observed: %b | PASS", Y);
    else
        $display("T02 Missing input | Expected: X | Observed: %b | FAIL", Y);
    
    // T03: Synthetic reset-priority constraint check
    reset = 1;
    enable = 1;
    input_a = 1;
    input_b = 1;

    expected = 0;

    #10;

    if (Y === expected)
        $display("T03 Reset constraint | Expected: 0 | Observed: %b | PASS", Y);
    else
        $display("T03 Reset constraint | Expected: 0 | Observed: %b | FAIL", Y);


    $finish;

end

endmodule
