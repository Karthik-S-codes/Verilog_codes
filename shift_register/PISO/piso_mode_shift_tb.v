module piso_mode_shift_tb;

reg clk, reset, mode;
reg A, B, C, D;
wire serial_out;

piso_mode_shift uut (
    .clk(clk),
    .reset(reset),
    .mode(mode),
    .A(A), .B(B), .C(C), .D(D),
    .serial_out(serial_out)
);

// Clock generation
always #5 clk = ~clk;

initial begin
    $monitor("Time=%0t | mode=%b | Serial Out=%b",
              $time, mode, serial_out);

    clk = 0;
    reset = 1;
    mode = 0;
    #10 reset = 0;

    // Parallel load (mode = 1)
    A=1; B=0; C=1; D=1;
    mode = 1; #10;

    // Shift operation (mode = 0)
    mode = 0; #50;

    #20 $finish;
end

endmodule

//iverilog piso_mode_shift.v piso_mode_shift_tb.v
//vvp a.out
