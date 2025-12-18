module piso_mode_shift (
    input  wire clk,
    input  wire reset,
    input  wire mode,       // mode = 1 → parallel load, mode = 0 → shift
    input  wire A,
    input  wire B,
    input  wire C,
    input  wire D,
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
    else if (mode) begin
        // Parallel load
        QA <= A;
        QB <= B;
        QC <= C;
        QD <= D;
    end
    else begin
        // Right shift
        QD <= QC;
        QC <= QB;
        QB <= QA;
        QA <= 1'b0;
    end
end

assign serial_out = QD;

endmodule
