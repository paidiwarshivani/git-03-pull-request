`timescale 1ns/1ps

// 8 x 32-bit register file, two read ports, one write port.
//
// Contract:
// - Synchronous, active-high reset clears every register to 0.
// - A write is stored on the rising edge of clk when we is 1
//   and waddr is not 0.
// - Register 0 is hardwired to 0. Writes to it are ignored.
//   Both read ports return 0 when the address is 0.
// - Reads are combinational. While we is 1 and waddr is not 0,
//   a read of waddr returns wdata in that same cycle (write
//   forwarding). Register 0 is never forwarded.
// - Reset wins over a write in the same cycle.
//
// This block is the design under review in git-03-pull-request.
// The prepared branches change this file on purpose.

module regfile (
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
            for (i = 0; i < 8; i = i + 1)
                regs[i] <= 32'h0000_0000;
        end else if (we && (waddr != 3'd0)) begin
            regs[waddr] <= wdata;
        end
    end

    wire write_hits = we && (waddr != 3'd0);

    assign rdata_a = (raddr_a == 3'd0) ? 32'h0000_0000 :
                     (write_hits && (raddr_a == waddr)) ? wdata :
                     regs[raddr_a];
    assign rdata_b = (raddr_b == 3'd0) ? 32'h0000_0000 :
                     (write_hits && (raddr_b == waddr)) ? wdata :
                     regs[raddr_b];

endmodule
