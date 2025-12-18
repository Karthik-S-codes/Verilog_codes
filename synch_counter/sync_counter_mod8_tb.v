module sync_counter_mod8_tb;

reg clk, reset;
wire Q0, Q1, Q2;

sync_counter_mod8 uut (
    .clk(clk),
    .reset(reset),
    .Q0(Q0),
    .Q1(Q1),
    .Q2(Q2)
);

// Clock generation
always #5 clk = ~clk;

initial begin
    $monitor("Time=%0t | Q2 Q1 Q0 = %b %b %b",
              $time, Q2, Q1, Q0);

    clk = 0;
    reset = 1;
    #10 reset = 0;

    #200 $finish;
end

endmodule
