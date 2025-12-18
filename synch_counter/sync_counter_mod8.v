module sync_counter_mod8 (
    input  wire clk,
    input  wire reset,
    output reg  Q0,
    output reg  Q1,
    output reg  Q2
);

always @(posedge clk or posedge reset) begin
    if (reset) begin
        Q0 <= 0;
        Q1 <= 0;
        Q2 <= 0;
    end
    else begin
        Q0 <= ~Q0;                 // toggles every clock
        Q1 <= Q1 ^ Q0;             // toggles when Q0 = 1
        Q2 <= Q2 ^ (Q0 & Q1);      // toggles when Q0 & Q1 = 1
    end
end

endmodule
