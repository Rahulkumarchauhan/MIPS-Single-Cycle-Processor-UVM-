class my_monitor extends uvm_monitor;
  `uvm_component_utils(my_monitor)

  virtual processor_if vif;
  uvm_analysis_port #(my_sequ_item) item_collected_port;

  function new(string name="my_monitor", uvm_component parent);
    super.new(name, parent);
    item_collected_port = new("item_collected_port", this);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db#(virtual processor_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("MON_VIF_ERR", "Virtual Interface get failed!")
    end
  endfunction

  virtual task run_phase(uvm_phase phase);
    my_sequ_item tracked_item;

    forever begin
      @(posedge vif.clk);
      
      // Trigger: Jab valid instruction execute ho rahi ho (clrn high ho)
      if (vif.clrn) begin
        tracked_item = my_sequ_item::type_id::create("tracked_item");
        
        // 1. Basic Info
        tracked_item.inst = vif.internal_inst;
        tracked_item.a    = vif.internal_ppc;

        // 2. ALU Data Capture (Aapka point: r_internal, qa, qb)
        // In signals se scoreboard verify karega ki calculation sahi thi ya nahi
        // Note: Aapko seq_item mein ye extra fields add karni padengi
        tracked_item.qa_val = vif.internal_qa; 
        tracked_item.qb_val = vif.internal_qb;
        tracked_item.alu_r  = vif.r_internal; 
        tracked_item.aluc   = vif.internal_aluc;

        // 3. Memory Data Capture (Aapka point: dout_internal)
        tracked_item.mem_out = vif.dout_internal;
        tracked_item.wmem    = vif.internal_wmem;

        // 4. RegFile Final Result
       tracked_item.internal_d    = vif.internal_d;
	tracked_item.internal_wn   = vif.internal_wn;
	tracked_item.internal_wreg = vif.internal_wreg;
        // Scoreboard ko bhej do
        item_collected_port.write(tracked_item);
        
        // Debugging ke liye detailed log
        if (vif.internal_wreg || vif.internal_wmem) begin
            `uvm_info("MON", $sformatf("Captured: PC=%h ALU_Out=%h Mem_Out=%h WB_Data=%h", 
                      vif.internal_ppc, vif.r_internal, vif.dout_internal, vif.internal_d), UVM_LOW)
        end
      end
    end
  endtask
endclass
