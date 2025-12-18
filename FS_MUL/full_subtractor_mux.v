module full_subtractor_mux (
    input  wire a,
    input  wire b,
    input  wire bin,
    output wire diff,
    output wire bout
);

    // DIFFERENCE using MUX
    // If bin = 0 → diff = a ^ b
    // If bin = 1 → diff = ~(a ^ b)
    assign diff = (bin == 0) ? (a ^ b) : ~(a ^ b);

    // BORROW using MUX
    // If a = 0 → bout = b | bin
    // If a = 1 → bout = b & bin
    assign bout = (a == 0) ? (b | bin) : (b & bin);

endmodule
