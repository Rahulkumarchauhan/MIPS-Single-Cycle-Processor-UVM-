interface processor_if (input clk);
    // --- Instruction Memory Outputs (For Driver/Analysis) ---
    logic [31:0] inst;
    logic [5:0]  op;
    logic [4:0]  rs, rt, rd;
    logic [4:0]  sa;
    logic [5:0]  func;
    logic [15:0] imm;
    logic [25:0] addr;
	logic [31:0] instr_mem_rom [0:63];
    // --- Processor Internal Wires (For Monitor/Scoreboard) ---
    logic [31:0] internal_ppc;
    logic [31:0] internal_inst;
    logic [31:0] internal_d;
    logic [4:0]  internal_wn;
    logic        internal_wreg;
    logic [31:0] internal_qa;
    logic [31:0] internal_qb;
    logic [31:0] r_internal;
    logic [31:0] dout_internal;
    logic        internal_wmem;
    logic [3:0]  internal_aluc;
    logic [5:0]  internal_op;
    logic [5:0]  internal_func;
    logic [4:0]  internal_rs;
    logic [4:0]  internal_rt;
    logic [4:0]  internal_rd;
    logic [15:0] internal_imm;
    logic [25:0] internal_addr;
    logic        internal_z;
    logic        clrn;
endinterface