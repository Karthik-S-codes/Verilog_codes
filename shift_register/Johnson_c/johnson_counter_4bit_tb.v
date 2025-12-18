module johnson_counter_4bit_tb;

reg clk, reset;
wire QA, QB, QC, QD;

johnson_counter_4bit uut (
    .clk(clk),
    .reset(reset),
    .QA(QA),
    .QB(QB),
    .QC(QC),
    .QD(QD)
);

// Clock generation
always #5 clk = ~clk;

initial begin
    $monitor("Time=%0t | QA QB QC QD = %b %b %b %b",
              $time, QA, QB, QC, QD);

    clk = 0;
    reset = 1;
    #10 reset = 0;

    #120 $finish;
end

endmodule

//iverilog johnson_counter_4bit.v johnson_counter_4bit_tb.v
//vvp a.out

