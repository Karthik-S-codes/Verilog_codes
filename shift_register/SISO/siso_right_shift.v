module siso_right_shift (
    input  wire clk,
    input  wire reset,
    input  wire serial_in,
    output wire serial_out
);

reg QA, QB, QC, QD;

always @(posedge clk or posedge reset) begin
    if (reset) begin
        QA <= 0;
        QB <= 0;
        QC <= 0;
        QD <= 0;
    end
    else begin
        QD <= QC;
        QC <= QB;
        QB <= QA;
        QA <= serial_in;
    end
end

assign serial_out = QD;

endmodule
