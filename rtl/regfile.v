`timescale 1ns/1ps

// 8 x 32-bit register file, two read ports, one write port.
//
// Contract:
// - Synchronous, active-high reset clears register 0 to 0 and
//   registers 1-7 to RESET_VALUE (default 0).
// - A write is stored on the rising edge of clk when we is 1
//   and waddr is not 0.
// - Register 0 is hardwired to 0. Writes to it are ignored.
//   Both read ports return 0 when the address is 0.
// - Reads are combinational. A write is visible after the
//   rising edge that stores it. There is no same-cycle bypass.
// - Reset wins over a write in the same cycle.
//
// This block is the design under review in git-03-pull-request.
// The prepared branches change this file on purpose.

module regfile #(
    parameter RESET_VALUE = 32'h0000_0000
) (
    input  wire        clk,
    input  wire        rst,
    input  wire        we,
    input  wire [2:0]  waddr,
    input  wire [31:0] wdata,
    input  wire [2:0]  raddr_a,
    input  wire [2:0]  raddr_b,
    output wire [31:0] rdata_a,
    output wire [31:0] rdata_b
);

    reg [31:0] regs [0:7];
    integer i;

    always @(posedge clk) begin
        if (rst) begin
            regs[0] <= 32'h0000_0000;
            for (i = 1; i < 8; i = i + 1)
                regs[i] <= RESET_VALUE;
        end else if (we && (waddr != 3'd0)) begin
            regs[waddr] <= wdata;
        end
    end

    assign rdata_a = (raddr_a == 3'd0) ? 32'h0000_0000 : regs[raddr_a];
    assign rdata_b = (raddr_b == 3'd0) ? 32'h0000_0000 : regs[raddr_b];

endmodule
