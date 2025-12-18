module comparator_2bit (
    input  wire A1, A0,
    input  wire B1, B0,
    output wire AeqB,
    output wire AltB,
    output wire AgtB
);

assign AeqB = (A1 == B1) && (A0 == B0);

assign AgtB = (A1 & ~B1) |
              ((A1 == B1) & (A0 & ~B0));

assign AltB = (~A1 & B1) |
              ((A1 == B1) & (~A0 & B0));

endmodule
