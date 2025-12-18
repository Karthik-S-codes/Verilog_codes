module full_adder_tb;

reg a, b, cin;
wire sum, cout;

full_adder uut (
    .a(a),
    .b(b),
    .cin(cin),
    .sum(sum),
    .cout(cout)
);

initial begin
    a = 0; b = 0; cin = 0;
    #10 a = 0; b = 0; cin = 1;
    #10 a = 0; b = 1; cin = 0;
    #10 a = 0; b = 1; cin = 1;
    #10 a = 1; b = 0; cin = 0;
    #10 a = 1; b = 0; cin = 1;
    #10 a = 1; b = 1; cin = 0;
    #10 a = 1; b = 1; cin = 1;
    #10 $finish;
end

initial begin
    $monitor("a=%b b=%b cin=%b | sum=%b cout=%b",
              a, b, cin, sum, cout);
end

endmodule


//iverilog -o sim.vvp full_adder.v full_adder_tb.v
//vvp sim.vvp
