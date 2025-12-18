module pipo_register (
    input  wire clk,
    input  wire reset,
    input  wire D0,
    input  wire D1,
    input  wire D2,
    input  wire D3,
    output reg  Q0,
    output reg  Q1,
    output reg  Q2,
    output reg  Q3
);

always @(posedge clk or posedge reset) begin
    if (reset) begin
        Q0 <= 0;
        Q1 <= 0;
        Q2 <= 0;
        Q3 <= 0;
    end
    else begin
        Q0 <= D0;
        Q1 <= D1;
        Q2 <= D2;
        Q3 <= D3;
    end
end

endmodule

//