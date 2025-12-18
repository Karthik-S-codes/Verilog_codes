module bcd_to_7seg_tb;

reg D, C, B, A;
wire a, b, c, d, e, f, g;

bcd_to_7seg uut (
    .D(D), .C(C), .B(B), .A(A),
    .a(a), .b(b), .c(c), .d(d),
    .e(e), .f(f), .g(g)
);

initial begin
    $monitor("DCBA=%b%b%b%b | a b c d e f g = %b %b %b %b %b %b %b",
              D,C,B,A,a,b,c,d,e,f,g);

    D=0; C=0; B=0; A=0; // 0
    #10 D=0; C=0; B=0; A=1; // 1
    #10 D=0; C=0; B=1; A=0; // 2
    #10 D=0; C=0; B=1; A=1; // 3
    #10 D=0; C=1; B=0; A=0; // 4
    #10 D=0; C=1; B=0; A=1; // 5
    #10 D=0; C=1; B=1; A=0; // 6
    #10 D=0; C=1; B=1; A=1; // 7
    #10 D=1; C=0; B=0; A=0; // 8
    #10 D=1; C=0; B=0; A=1; // 9

    #10 $finish;
end

endmodule
