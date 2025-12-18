module pipo_register_tb;

reg clk, reset;
reg D0, D1, D2, D3;
wire Q0, Q1, Q2, Q3;

pipo_register uut (
    .clk(clk),
    .reset(reset),
    .D0(D0), .D1(D1), .D2(D2), .D3(D3),
    .Q0(Q0), .Q1(Q1), .Q2(Q2), .Q3(Q3)
);

// Clock generation
always #5 clk = ~clk;

initial begin
    $monitor("Time=%0t | D=%b%b%b%b | Q=%b%b%b%b",
              $time, D3,D2,D1,D0, Q3,Q2,Q1,Q0);

    clk = 0;
    reset = 1;
    #10 reset = 0;

    D3=0; D2=0; D1=1; D0=1; #10;
    D3=1; D2=0; D1=1; D0=0; #10;
    D3=1; D2=1; D1=0; D0=1; #10;

    #20 $finish;
end

endmodule


//iverilog pipo_register.v pipo_register_tb.v
//vvp a.out
