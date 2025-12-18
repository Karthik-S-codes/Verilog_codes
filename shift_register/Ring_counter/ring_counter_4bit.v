module ring_counter_4bit (
    input  wire clk,
    input  wire reset,
    output reg  QA,
    output reg  QB,
    output reg  QC,
    output reg  QD
);

always @(posedge clk or posedge reset) begin
    if (reset) begin
        QA <= 1;
        QB <= 0;
        QC <= 0;
        QD <= 0;
    end
    else begin
        QA <= QD;
        QB <= QA;
        QC <= QB;
        QD <= QC;
    end
end

endmodule
