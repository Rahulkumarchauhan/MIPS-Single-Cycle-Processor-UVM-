class my_sequ_item extends uvm_sequence_item;
    // --- Randomized Fields (For Sequence/Driver) ---
    rand bit [31:0] a;      // Address in memory
    rand bit [31:0] inst;   // Full 32-bit Instruction

    rand bit [5:0]  op;
    rand bit [4:0]  rs, rt, rd;
    rand bit [4:0]  sa;
    rand bit [5:0]  func;
    rand bit [15:0] imm;
    rand bit [25:0] addr;

    // --- Monitor/Analysis Fields (Non-Rand, for Scoreboard) ---
    
    bit [31:0] internal_ppc;
    bit [31:0] internal_inst;
    bit [31:0] internal_d;
    bit [4:0]  internal_wn;
    bit        internal_wreg;
    bit [31:0] qa_val;       // mapping from internal_qa
    bit [31:0] qb_val;       // mapping from internal_qb
    bit [31:0] alu_r;        // mapping from r_internal
    bit [31:0] mem_out;      // mapping from dout_internal
    bit        wmem;         // mapping from internal_wmem
    bit [3:0]  aluc;         // mapping from internal_aluc
    bit        clrn;

    // --- Constraints ---
    constraint c_mips_format {
        inst[31:26] == op;
        inst[25:21] == rs;
        inst[20:16] == rt;
        inst[15:11] == rd;
        inst[10:6]  == sa;
        inst[5:0]   == func;
        inst[15:0]  == imm;
        inst[25:0]  == addr;
    }

    constraint c_address {
        a[1:0] == 2'b00; 
        a < 256; 
    }

    // --- Automation Macros ---
    `uvm_object_utils_begin(my_sequ_item)
        `uvm_field_int(a,             UVM_ALL_ON)
        `uvm_field_int(inst,          UVM_ALL_ON)
        `uvm_field_int(op,            UVM_ALL_ON)
        `uvm_field_int(rs,            UVM_ALL_ON)
        `uvm_field_int(rt,            UVM_ALL_ON)
        `uvm_field_int(rd,            UVM_ALL_ON)
        `uvm_field_int(sa,            UVM_ALL_ON)
        `uvm_field_int(func,          UVM_ALL_ON)
        `uvm_field_int(imm,           UVM_ALL_ON)
        `uvm_field_int(addr,          UVM_ALL_ON)
        // Adding analysis fields to macros for printing/copying
        `uvm_field_int(internal_ppc,  UVM_ALL_ON)
        `uvm_field_int(internal_d,    UVM_ALL_ON)
        `uvm_field_int(internal_wn,   UVM_ALL_ON)
        `uvm_field_int(internal_wreg, UVM_ALL_ON)
        `uvm_field_int(qa_val,        UVM_ALL_ON)
        `uvm_field_int(qb_val,        UVM_ALL_ON)
        `uvm_field_int(alu_r,         UVM_ALL_ON)
        `uvm_field_int(mem_out,       UVM_ALL_ON)
        `uvm_field_int(wmem,          UVM_ALL_ON)
        `uvm_field_int(aluc,          UVM_ALL_ON)
        `uvm_field_int(clrn,          UVM_ALL_ON)
    `uvm_object_utils_end

    function new(string name ="my_sequ_item");
        super.new(name);
    endfunction
endclass
