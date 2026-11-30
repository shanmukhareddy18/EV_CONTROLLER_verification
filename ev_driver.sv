class ev_driver extends uvm_driver #(ev_seq_item);   
`uvm_component_utils(ev_driver) 
   virtual  ev_interface.drv_mp  vif; 
  function new(string name="ev_driver", uvm_component parent); 
     super.new(name,parent); 
   endfunction 

  function void build_phase(uvm_phase phase); 
     super.build_phase(phase); 
     if(!uvm_config_db#(virtual  ev_interface.drv_mp )::get(this,"","vif",vif)) 
          `uvm_fatal("config in driver",UVM_NONE) 
   endfunction 

task run_phase(uvm_phase phase); 
 repeat(4) @(vif.drv_cb); 
forever 
begin 
   seq_item_port.get_next_item(req);
  vif.drv_cb.rst_n<=req.rst; 
  vif.drv_cb.ui_in<=req.ui_in; 
  vif.drv_cb.ena<=req.ena; 
    repeat(517510) @(vif.drv_cb); 
  seq_item_port.item_done();  
end 
endtask 

endclass 

class error_driver extends ev_driver #(ev_seq_item);
`uvm_component_utils(error_driver)
   virtual  ev_interface.drv_mp  vif;
  function new(string name="error_driver", uvm_component parent);
     super.new(name,parent);
   endfunction

  function void build_phase(uvm_phase phase);
     super.build_phase(phase);
     if(!uvm_config_db#(virtual  ev_interface.drv_mp )::get(this,"","vif",vif))
          `uvm_fatal("config in driver",UVM_NONE)
   endfunction

task run_phase(uvm_phase phase);
 repeat(4) @(vif.drv_cb);
forever
begin
   seq_item_port.get_next_item(req);
  vif.drv_cb.ui_in<=req.ui_in;
  vif.drv_cb.ena<=req.ena;
  @(vif.drv_cb);
  seq_item_port.item_done();
end
endtask

endclass
