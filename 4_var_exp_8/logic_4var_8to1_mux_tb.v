module logic_4var_8to1_mux_tb;

reg A, B, C, D;
wire F;

logic_4var_8to1_mux uut (
    .A(A),
    .B(B),
    .C(C),
    .D(D),
    .F(F)
);

initial begin
    $monitor("A=%b B=%b C=%b D=%b | F=%b", A, B, C, D, F);

    A=0; B=0; C=0; D=0;
    #10 A=0; B=0; C=0; D=1;
    #10 A=0; B=1; C=0; D=1;
    #10 A=1; B=0; C=0; D=0;
    #10 A=1; B=0; C=1; D=0;
    #10 A=1; B=1; C=0; D=1;
    #10 A=1; B=1; C=1; D=0;

    #10 $finish;
end

endmodule


//iverilog logic_4var_8to1_mux.v logic_4var_8to1_mux_tb.v
//vvp a.out
