module full_subtractor_demux (
    input wire a,
    input wire b,
    input wire bin,
    output wire diff,
    output wire bout
);

wire [7:0] y;

// 1-to-8 DEMUX (input = 1)
assign y = (a==0 && b==0 && bin==0) ? 8'b00000001 :
           (a==0 && b==0 && bin==1) ? 8'b00000010 :
           (a==0 && b==1 && bin==0) ? 8'b00000100 :
           (a==0 && b==1 && bin==1) ? 8'b00001000 :
           (a==1 && b==0 && bin==0) ? 8'b00010000 :
           (a==1 && b==0 && bin==1) ? 8'b00100000 :
           (a==1 && b==1 && bin==0) ? 8'b01000000 :
                                      8'b10000000;

// DIFF = m1 + m2 + m4 + m7
assign diff = y[1] | y[2] | y[4] | y[7];

// BORROW = m1 + m2 + m3 + m7
assign bout = y[1] | y[2] | y[3] | y[7];

endmodule
