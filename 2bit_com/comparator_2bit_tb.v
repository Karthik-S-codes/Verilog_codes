module comparator_2bit_tb;

reg A1, A0, B1, B0;
wire AeqB, AltB, AgtB;

comparator_2bit uut (
    .A1(A1), .A0(A0),
    .B1(B1), .B0(B0),
    .AeqB(AeqB),
    .AltB(AltB),
    .AgtB(AgtB)
);

initial begin
    $monitor("A=%b%b B=%b%b | A=B=%b A<B=%b A>B=%b",
              A1, A0, B1, B0, AeqB, AltB, AgtB);

    A1=0; A0=0; B1=0; B0=0;
    #10 A1=0; A0=0; B1=0; B0=1;
    #10 A1=0; A0=0; B1=1; B0=0;
    #10 A1=0; A0=0; B1=1; B0=1;

    #10 A1=0; A0=1; B1=0; B0=0;
    #10 A1=0; A0=1; B1=0; B0=1;
    #10 A1=0; A0=1; B1=1; B0=0;
    #10 A1=0; A0=1; B1=1; B0=1;

    #10 A1=1; A0=0; B1=0; B0=0;
    #10 A1=1; A0=0; B1=0; B0=1;
    #10 A1=1; A0=0; B1=1; B0=0;
    #10 A1=1; A0=0; B1=1; B0=1;

    #10 A1=1; A0=1; B1=0; B0=0;
    #10 A1=1; A0=1; B1=0; B0=1;
    #10 A1=1; A0=1; B1=1; B0=0;
    #10 A1=1; A0=1; B1=1; B0=1;

    #10 $finish;
end

endmodule


//iverilog comparator_2bit.v comparator_2bit_tb.v
//vvp a.out
