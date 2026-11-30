class ev_sequencer extends uvm_sequencer #(ev_seq_item); 
`uvm_component_utils(ev_sequencer) 
function new(string name="ev_sequencer",uvm_component parent); 
super.new(name,parent); 
endfunction 
endclass
