module full_adder_mux (
    input  wire a,
    input  wire b,
    input  wire cin,
    output wire sum,
    output wire cout
);

    // SUM using MUX
    assign sum  = (cin == 0) ? (a ^ b) : ~(a ^ b);

    // CARRY using MUX
    assign cout = (a == 0) ? (b & cin) : (b | cin);

endmodule


//iverilog full_adder_mux.v full_adder_mux_tb.v
//vvp a.out
