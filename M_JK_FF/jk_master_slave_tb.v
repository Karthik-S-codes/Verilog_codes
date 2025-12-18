module jk_master_slave_tb;

reg J, K, clk;
wire Q, Qbar;

jk_master_slave uut (
    .J(J),
    .K(K),
    .clk(clk),
    .Q(Q),
    .Qbar(Qbar)
);

// Clock generation
always #5 clk = ~clk;

initial begin
    $monitor("Time=%0t J=%b K=%b Q=%b Qbar=%b",
              $time, J, K, Q, Qbar);

    clk = 0;

    J=0; K=0;   // No change
    #10 J=0; K=1;   // Reset
    #10 J=1; K=0;   // Set
    #10 J=1; K=1;   // Toggle
    #20 J=0; K=0;

    #20 $finish;
end

endmodule
