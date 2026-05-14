import "DPI-C" function int mips_golden_model(int instr, int pc, int qa, int qb);

class my_scoreboard extends uvm_scoreboard;
    `uvm_component_utils(my_scoreboard)

    // Monitor se data lene ke liye Port
    uvm_analysis_imp #(my_sequ_item, my_scoreboard) item_collected_export;

    // DPI-C function import (Reference Model)
    

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        item_collected_export = new("item_collected_export", this);
    endfunction

    // Monitor jab 'write' call karega, tab ye execute hoga
    virtual function void write(my_sequ_item trans);
        int expected_result;
        
        // 1. C-Model (DPI-C) ko internal signals bhej kar expected result lo
        expected_result = mips_golden_model(trans.inst, trans.a, trans.qa_val, trans.qb_val);

        // 2. Comparison Logic
        if (trans.internal_d === expected_result) begin
            `uvm_info("SCB", "MATCH! RTL and C-Model are same", UVM_LOW)
        end else begin
            `uvm_error("SCB", "MISMATCH! RTL result differs from C-Model")
        end
    endfunction
endclass
