module full_adder_demux (
    input wire a,
    input wire b,
    input wire cin,
    output wire sum,
    output wire cout
);

wire [7:0] y;

// 1-to-8 DEMUX (input = 1)
assign y = (a==0 && b==0 && cin==0) ? 8'b00000001 :
           (a==0 && b==0 && cin==1) ? 8'b00000010 :
           (a==0 && b==1 && cin==0) ? 8'b00000100 :
           (a==0 && b==1 && cin==1) ? 8'b00001000 :
           (a==1 && b==0 && cin==0) ? 8'b00010000 :
           (a==1 && b==0 && cin==1) ? 8'b00100000 :
           (a==1 && b==1 && cin==0) ? 8'b01000000 :
                                      8'b10000000;

// SUM = m1 + m2 + m4 + m7
assign sum  = y[1] | y[2] | y[4] | y[7];

// CARRY = m3 + m5 + m6 + m7
assign cout = y[3] | y[5] | y[6] | y[7];

endmodule
