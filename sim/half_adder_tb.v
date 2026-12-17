`timescale 1ns/1ps

module half_adder_tb;

    reg a, b;
    wire sum, carry;

    half_adder dut (
        .a(a),
        .b(b),
        .sum(sum),
        .carry(carry)
    );

    initial begin
        $dumpfile("sim/half_adder.vcd");
        $dumpvars(0, half_adder_tb);

        $display("----------------------------------");
        $display(" a | b | sum | carry | Status");
        $display("----------------------------------");

        a = 0; b = 0; #10;
        $display(" %b | %b |  %b  |   %b   | %s", a, b, sum, carry, (sum === 0 && carry === 0) ? "PASS" : "FAIL");

        a = 0; b = 1; #10;
        $display(" %b | %b |  %b  |   %b   | %s", a, b, sum, carry, (sum === 1 && carry === 0) ? "PASS" : "FAIL");

        a = 1; b = 0; #10;
        $display(" %b | %b |  %b  |   %b   | %s", a, b, sum, carry, (sum === 1 && carry === 0) ? "PASS" : "FAIL");

        a = 1; b = 1; #10;
        $display(" %b | %b |  %b  |   %b   | %s", a, b, sum, carry, (sum === 0 && carry === 1) ? "PASS" : "FAIL");

        $display("----------------------------------");
        $finish;
    end

endmodule
