module logic_4var_mux (
    input wire A,
    input wire B,
    input wire C,
    input wire D,
    output wire F
);

wire B_not;
assign B_not = ~B;

assign F = (C == 0 && D == 0) ? B_not :
           (C == 0 && D == 1) ? 1'b1  :
           (C == 1 && D == 0) ? A     :
                                B;

endmodule
    