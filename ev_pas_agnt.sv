class pas_agent extends uvm_agent;
  `uvm_component_utils(pas_agent)
  
  out_mon mon;
  
  function new(string name = "pas_agent", uvm_component parent = null);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
      mon = out_mon::type_id::create("mon",this);
  endfunction      
endclass
