module logic_4var_8to1_mux (
    input wire A,
    input wire B,
    input wire C,
    input wire D,
    output wire F
);

assign F = (A==0 && B==0 && C==0) ? D :
           (A==0 && B==0 && C==1) ? D :
           (A==0 && B==1 && C==0) ? D :
           (A==0 && B==1 && C==1) ? D :
           (A==1 && B==0 && C==0) ? 1'b1 :
           (A==1 && B==0 && C==1) ? 1'b1 :
           (A==1 && B==1 && C==0) ? D :
                                    D;

endmodule
