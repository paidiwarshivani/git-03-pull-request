// Self-checking testbench for rtl/regfile.v.
// Prints PASS or FAIL for each check.
// Exits 0 when every check passes. A failure calls $fatal, which
// Icarus Verilog reports as a non-zero exit so `make sim` fails.

`timescale 1ns/1ps

module tb_regfile;
    reg         clk;
    reg         rst;
    reg         we;
    reg  [2:0]  waddr;
    reg  [31:0] wdata;
    reg  [2:0]  raddr_a;
    reg  [2:0]  raddr_b;
    wire [31:0] rdata_a;
    wire [31:0] rdata_b;

    integer errors;

    regfile dut (
        .clk     (clk),
        .rst     (rst),
        .we      (we),
        .waddr   (waddr),
        .wdata   (wdata),
        .raddr_a (raddr_a),
        .raddr_b (raddr_b),
        .rdata_a (rdata_a),
        .rdata_b (rdata_b)
    );

    initial clk = 1'b0;
    always #5 clk = ~clk;

    task check;
        input [31:0] got;
        input [31:0] exp;
        input [8*64-1:0] label;
        begin
            if (got !== exp) begin
                $display("FAIL: %0s  got 0x%h  expected 0x%h", label, got, exp);
                errors = errors + 1;
            end else begin
                $display("PASS: %0s", label);
            end
        end
    endtask

    task apply_reset;
        begin
            @(negedge clk);
            rst = 1'b1;
            we  = 1'b0;
            @(posedge clk);
            #1;
            @(negedge clk);
            rst = 1'b0;
        end
    endtask

    // Drive we/waddr/wdata through one rising edge, then drop we.
    task write_reg;
        input [2:0]  addr;
        input [31:0] data;
        input        enable;
        begin
            @(negedge clk);
            we    = enable;
            waddr = addr;
            wdata = data;
            @(posedge clk);
            #1;
            we = 1'b0;
        end
    endtask

    initial begin
        errors  = 0;
        rst     = 1'b0;
        we      = 1'b0;
        waddr   = 3'd0;
        wdata   = 32'h0000_0000;
        raddr_a = 3'd0;
        raddr_b = 3'd0;

        apply_reset();
        raddr_a = 3'd0;
        raddr_b = 3'd7;
        #1;
        check(rdata_a, 32'h0000_0000, "reset: port A reads r0 as 0");
        check(rdata_b, 32'h0000_0000, "reset: port B reads r7 as 0");

        write_reg(3'd1, 32'h1111_1111, 1'b1);
        raddr_a = 3'd1;
        #1;
        check(rdata_a, 32'h1111_1111, "write: r1 stores when we is 1");

        write_reg(3'd2, 32'h2222_2222, 1'b1);
        write_reg(3'd3, 32'h3333_3333, 1'b1);
        raddr_a = 3'd2;
        raddr_b = 3'd3;
        #1;
        check(rdata_a, 32'h2222_2222, "read: port A returns r2");
        check(rdata_b, 32'h3333_3333, "read: port B returns r3");

        write_reg(3'd2, 32'hDEAD_BEEF, 1'b0);
        raddr_a = 3'd2;
        #1;
        check(rdata_a, 32'h2222_2222, "we low: r2 keeps 0x22222222");

        write_reg(3'd0, 32'hFFFF_FFFF, 1'b1);
        raddr_a = 3'd0;
        raddr_b = 3'd1;
        #1;
        check(rdata_a, 32'h0000_0000, "r0 stays 0 after a write");
        check(rdata_b, 32'h1111_1111, "write to r0 does not change r1");

        apply_reset();
        raddr_a = 3'd1;
        #1;
        check(rdata_a, 32'h0000_0000, "reset again: r1 is 0");

        write_reg(3'd7, 32'h7777_7777, 1'b1);
        raddr_b = 3'd7;
        #1;
        check(rdata_b, 32'h7777_7777, "write: r7 stores 0x77777777");

        // Same-cycle forwarding: the new data is visible before the edge.
        @(negedge clk);
        we      = 1'b1;
        waddr   = 3'd1;
        wdata   = 32'hAAAA_BBBB;
        raddr_a = 3'd1;
        #1;
        check(rdata_a, 32'hAAAA_BBBB, "forward: r1 shows wdata before the clock");
        @(posedge clk);
        #1;
        we = 1'b0;
        #1;
        check(rdata_a, 32'hAAAA_BBBB, "forward: r1 keeps wdata after the clock");

        @(negedge clk);
        we    = 1'b0;
        waddr = 3'd1;
        wdata = 32'h0101_0101;
        #1;
        check(rdata_a, 32'hAAAA_BBBB, "forward: we low leaves the stored r1");

        @(negedge clk);
        we      = 1'b1;
        waddr   = 3'd2;
        wdata   = 32'h5555_5555;
        raddr_a = 3'd1;
        raddr_b = 3'd2;
        #1;
        check(rdata_a, 32'hAAAA_BBBB, "forward: a write to r2 does not change r1");
        check(rdata_b, 32'h5555_5555, "forward: port B shows the r2 write");
        @(posedge clk);
        #1;
        we = 1'b0;

        @(negedge clk);
        we      = 1'b1;
        waddr   = 3'd0;
        wdata   = 32'hFFFF_FFFF;
        raddr_a = 3'd0;
        #1;
        check(rdata_a, 32'h0000_0000, "forward: r0 stays 0 while we is 1");
        we = 1'b0;

        if (errors == 0) begin
            $display("All checks passed.");
            $finish;
        end else begin
            $fatal(1, "%0d check(s) failed.", errors);
        end
    end
endmodule
