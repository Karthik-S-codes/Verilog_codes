module siso_right_shift_tb;

reg clk, reset, serial_in;
wire serial_out;

siso_right_shift uut (
    .clk(clk),
    .reset(reset),
    .serial_in(serial_in),
    .serial_out(serial_out)
);

// Clock generation
always #5 clk = ~clk;

initial begin
    $monitor("Time=%0t | Serial In=%b | Serial Out=%b",
              $time, serial_in, serial_out);

    clk = 0;
    reset = 1;
    serial_in = 0;
    #10 reset = 0;

    // d0 d1 d2 d3
    serial_in = 0; #10;
    serial_in = 1; #10;
    serial_in = 1; #10;
    serial_in = 1; #10;

    serial_in = 0; #40;   // dummy clocks to see output

    #20 $finish;
end

endmodule

//iverilog siso_right_shift.v siso_right_shift_tb.v
// vvp a.out