module jk_master_slave (
    input  wire J,
    input  wire K,
    input  wire clk,
    output reg  Q,
    output wire Qbar
);

reg master_Q;

// Master latch (active HIGH)
always @(posedge clk) begin
    case ({J, K})
        2'b00: master_Q <= master_Q;      // No change
        2'b01: master_Q <= 1'b0;           // Reset
        2'b10: master_Q <= 1'b1;           // Set
        2'b11: master_Q <= ~master_Q;      // Toggle
    endcase
end

// Slave latch (active LOW)
always @(negedge clk) begin
    Q <= master_Q;
end

assign Qbar = ~Q;

endmodule

//iverilog jk_master_slave.v jk_master_slave_tb.v
//vvp a.out