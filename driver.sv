class my_driver extends uvm_driver #(my_sequ_item); // Aapka seq_item use ho raha hai
  `uvm_component_utils(my_driver)
  
  // Interface change: processor_if ya inst_mem_if use karein
  virtual processor_if vif; 

  function new(string name="my_driver", uvm_component parent=null);
    super.new(name,parent);
  endfunction

 virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db#(virtual processor_if)::get(this, "", "vif", vif)) begin
       `uvm_fatal("DRV_VIF_FAIL", "Virtual interface get failed!")
    end
  endfunction
  
  task run_phase (uvm_phase phase);
    forever begin
      seq_item_port.get_next_item(req);
      drive_item(req);
      seq_item_port.item_done();
    end
  endtask

  task drive_item(my_sequ_item req);
    // Processor verification mein hum clock ke sath memory "inject" karte hain
    @(posedge vif.clk);
    
    vif.instr_mem_rom[req.a >> 2] = req.inst; 
    
    `uvm_info("DRV", $sformatf("Injected Instr: %h at Addr: %h", req.inst, req.a), UVM_LOW)
  endtask
  
endclass
