class ev_env extends uvm_env;
  `uvm_component_utils(ev_env)
  
  act_agent aa;
  pas_agent pa;
//  ev_scoreboard scb;
  ev_cov cv;
  
  ev_sb scb;

  function new(string name = "ev_env", uvm_component parent = null);
    super.new(name,parent);
  endfunction
  
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    
    aa = act_agent::type_id::create("aa",this);
    pa = pas_agent::type_id::create("pa",this);
    //scb = ev_scoreboard::type_id::create("scb",this);
    scb = ev_sb::type_id::create("scb",this);
    cv = ev_cov::type_id::create("cv",this);
  endfunction
  
  
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    aa.mon.ap.connect(scb.inp_fifo.analysis_export);
    pa.mon.ap.connect(scb.out_fifo.analysis_export);
    aa.mon.ap.connect(cv.ai);
  endfunction
endclass
