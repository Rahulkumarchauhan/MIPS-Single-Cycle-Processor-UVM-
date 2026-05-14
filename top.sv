module top;
  import uvm_pkg::*;
  `include "uvm_macros.svh"
  
  // Files Include (Ensure paths are correct)
  `include "interface.sv"
  `include "seq_item.sv"
  `include "sequence.sv"
  `include "sequencer.sv"
  `include "driver.sv"
  `include "monitor.sv"
  `include "scoreboard.sv"
  `include "agent.sv"
  `include "env.sv"
  `include "test.sv"

  bit clk;
  bit clrn;

  // Clock Generation
  always #5 clk = ~clk;

  // Interface Instance
  processor_if intf(clk);

  // DUT Instance
  processor dut (
    .clk(clk),
    .clrn(clrn)
  );

  // Connection: Interface signals ko DUT internals se jodo
  assign intf.clrn = clrn;
  assign intf.internal_inst = dut.internal_inst;
  assign intf.internal_ppc  = dut.internal_ppc;
  assign intf.internal_d    = dut.internal_d;
  assign intf.internal_wn   = dut.internal_wn;
  assign intf.internal_wreg = dut.internal_wreg;
  assign intf.internal_qa   = dut.internal_qa;
  assign intf.internal_qb   = dut.internal_qb;
  assign intf.r_internal    = dut.r_internal;
  assign intf.dout_internal = dut.dout_internal;
  assign intf.internal_wmem = dut.internal_wmem;
assign dut.im.rom = intf.instr_mem_rom;
initial begin
    // FIX: Match the interface type (processor_if)
    uvm_config_db#(virtual processor_if)::set(null, "*", "vif", intf);

    // Initial Reset
    clrn = 0;
    #15 clrn = 1;

    
  end

  initial begin
run_test("my_test"); 
    $dumpfile("dump.vcd");
    $dumpvars(0, top);
  end
endmodule
