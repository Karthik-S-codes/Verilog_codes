module async_counter_3bit (
    input  wire clk,
    input  wire reset,
    output reg  Q0,
    output reg  Q1,
    output reg  Q2
);

// LSB flip-flop
always @(posedge clk or posedge reset) begin
    if (reset)
        Q0 <= 0;
    else
        Q0 <= ~Q0;
end

// Middle bit flip-flop (clocked by Q0)
always @(posedge Q0 or posedge reset) begin
    if (reset)
        Q1 <= 0;
    else
        Q1 <= ~Q1;
end

// MSB flip-flop (clocked by Q1)
always @(posedge Q1 or posedge reset) begin
    if (reset)
        Q2 <= 0;
    else
        Q2 <= ~Q2;
end

endmodule
