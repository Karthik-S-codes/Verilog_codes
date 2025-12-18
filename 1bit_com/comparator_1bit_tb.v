module comparator_1bit_tb;

reg A, B;
wire AeqB, AltB, AgtB;

comparator_1bit uut (
    .A(A),
    .B(B),
    .AeqB(AeqB),
    .AltB(AltB),
    .AgtB(AgtB)
);

initial begin
    $monitor("A=%b B=%b | A=B=%b A<B=%b A>B=%b",
              A, B, AeqB, AltB, AgtB);

    A=0; B=0;
    #10 A=0; B=1;
    #10 A=1; B=0;
    #10 A=1; B=1;

    #10 $finish;
end

endmodule


