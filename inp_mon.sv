class inp_mon extends uvm_monitor; 
  `uvm_component_utils(inp_mon) 
  function new(string name="inp_mon",uvm_component parent); 
super.new(name,parent); 
endfunction 

  uvm_analysis_port#(ev_seq_item) ap; 
virtual ev_interface.mon_mp vif; 

function void build_phase(uvm_phase phase); 
super.build_phase(phase); 
  if(!uvm_config_db#(virtual ev_interface.mon_mp)::get(this,"","vif",vif)) 
    `uvm_fatal("config in inp monitor",UVM_NONE) 
   ap=new("ap",this); 
endfunction 

ev_seq_item tr; 
task run_phase(uvm_phase phase); 
forever begin 
@(vif.mon_cb); 

tr=ev_seq_item::type_id::create("tr"); 
tr.rst=vif.mon_cb.rst_n;  
tr.ui_in=vif.mon_cb.ui_in; 
tr.uio_in=vif.mon_cb.uio_in; 
tr.ena=vif.mon_cb.ena; 
//`uvm_info("INP_MON",$sformatf("ui_in= %d",tr.ui_in),UVM_NONE)
ap.write(tr); 
end 
endtask 
endclass 
