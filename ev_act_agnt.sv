class act_agent extends uvm_agent;
  `uvm_component_utils(act_agent)
  
  ev_driver drv;
  inp_mon mon;
  ev_sequencer sqr;
  
  function new(string name = "act_agent", uvm_component parent = null);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    drv = ev_driver::type_id::create("drv", this);
    sqr = ev_sequencer::type_id::create("sqr", this); 						            
    mon = inp_mon::type_id::create("mon", this);   
  endfunction
       
       
       
  function void connect_phase(uvm_phase phase);
  	super.connect_phase(phase);
    drv.seq_item_port.connect(sqr.seq_item_export);
  endfunction
endclass
