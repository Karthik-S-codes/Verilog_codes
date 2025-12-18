module sipo_right_shift_tb;

reg clk, reset, serial_in;
wire QA, QB, QC, QD;

sipo_right_shift uut (
    .clk(clk),
    .reset(reset),
    .serial_in(serial_in),
    .QA(QA),
    .QB(QB),
    .QC(QC),
    .QD(QD)
);

// Clock generation
always #5 clk = ~clk;

initial begin
    $monitor("Time=%0t | Serial=%b | QA QB QC QD = %b %b %b %b",
              $time, serial_in, QA, QB, QC, QD);

    clk = 0;
    reset = 1;
    serial_in = 0;
    #10 reset = 0;

    serial_in = 0; #10;
    serial_in = 1; #10;
    serial_in = 1; #10;
    serial_in = 1; #10;

    #20 $finish;
end

endmodule

//iverilog sipo_right_shift.v sipo_right_shift_tb.v
// vvp a.out