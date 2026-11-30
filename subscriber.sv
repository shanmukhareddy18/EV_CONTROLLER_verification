class ev_cov extends uvm_subscriber #(ev_seq_item);
  `uvm_component_utils(ev_cov)
  uvm_analysis_imp #(ev_seq_item,ev_cov) ai;
  ev_seq_item tr;
 
  function new(string name = "ev_cov", uvm_component parent = null);
    super.new(name,parent);
    cg = new();
  endfunction
 
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    ai = new("ai",this);
  endfunction
 
  covergroup cg;
    CP_01: coverpoint tr.ui_in[0];
    CP_02: coverpoint tr.ui_in[1];
    CP_03: coverpoint tr.ui_in[2];
    CP_04: coverpoint tr.ui_in[3];
    CP_05: coverpoint tr.ui_in[4];
    CP_06: coverpoint tr.ui_in[5];
    CP_07: coverpoint tr.ui_in[6];
    CP_08: coverpoint tr.ui_in[7];
 
 
    CP_09: coverpoint tr.ui_in{
      bins a[] = {0,1,3,7,23,15,39,71,135,239};
    }
 
    //CP_10: coverpoint tr.ui_in[]{};
    CP_11: coverpoint tr.ui_in[7:5]{
      bins a[] = {3,5,6,7};
    }
 
    CP_12: coverpoint tr.ui_in[4:3]{
      bins a = {3};
    }
 
 
    CP_14: coverpoint tr.ui_in{
      bins a = (7=>15);
    }
 
    CP_15: coverpoint tr.ui_in{
      bins a = (7=>39);
      bins b = (7=>71);
      bins c = (7=>135);
      bins d = (7=>239);
    }
  endgroup
 
  function void write(ev_seq_item t);
    tr = t;
    cg.sample();
  endfunction
endclass
