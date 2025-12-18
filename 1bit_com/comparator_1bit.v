module comparator_1bit (
    input  wire A,
    input  wire B,
    output wire AeqB,
    output wire AltB,
    output wire AgtB
);

assign AeqB = ~(A ^ B);   // XNOR
assign AgtB =  A & ~B;
assign AltB = ~A &  B;

endmodule


// iverilog comparator_1bit.v comparator_1bit_tb.v