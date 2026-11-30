class out_mon extends uvm_monitor; 
  `uvm_component_utils(out_mon) 
  function new(string name="out_mon",uvm_component parent); 
super.new(name,parent); 
endfunction 

  uvm_analysis_port#(ev_seq_item) ap; 
virtual ev_interface.mon_mp vif; 

function void build_phase(uvm_phase phase); 
super.build_phase(phase); 
  if(!uvm_config_db#(virtual ev_interface.mon_mp)::get(this,"","vif",vif)) 
    `uvm_fatal("config in out monitor",UVM_NONE) 
   ap=new("ap",this); 
endfunction 

ev_seq_item tr; 
task run_phase(uvm_phase phase); 
@(vif.mon_cb); 
forever begin 
@(vif.mon_cb); 

tr=ev_seq_item::type_id::create("tr"); 
  
tr.uo_out=vif.mon_cb.uo_out; 
tr.uio_out=vif.mon_cb.uio_out; 
tr.uio_oe=vif.mon_cb.uio_oe;
 //if(tr.uo_out!=0)
//   `uvm_info("OUT_MON",$sformatf("uo_out=%b",tr.uo_out),UVM_NONE)
ap.write(tr); 
end 
endtask 
endclass 

