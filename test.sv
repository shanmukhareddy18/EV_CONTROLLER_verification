 
class ev_base_test extends uvm_test;
  `uvm_component_utils(ev_base_test)
  ev_env e;
  function new(string name = "ev_base_test", uvm_component parent = null);

    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);

    super.build_phase(phase);

    e = ev_env::type_id::create("e", this);

  endfunction

  function void end_of_elaboration_phase(uvm_phase phase);

    super.end_of_elaboration_phase(phase);

    uvm_top.print_topology();

  endfunction

endclass

class tr1_test extends ev_base_test;
  `uvm_component_utils(tr1_test)
 
  tr9 s1;
 
  function new(string name = "tr1_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction
 
  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    uvm_top.set_timeout(2_000_000_000, 1);
    s1 = tr9::type_id::create("s1");
    s1.start(e.aa.sqr);
    repeat(420000) @(e.aa.drv.vif.drv_cb);
    phase.drop_objection(this);
  endtask
endclass
 
class tr3_test extends ev_base_test;
  `uvm_component_utils(tr3_test)
  tr3 s1;
  function new(string name = "tr3_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction
  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    uvm_top.set_timeout(2_000_000_000, 1);
    s1 = tr3::type_id::create("s1");
    s1.start(e.aa.sqr);
     //phase.phase_done.set_drain_time(this, 1680000ns);
    repeat(420000) @(e.aa.drv.vif.drv_cb);
    phase.drop_objection(this);
  endtask

endclass

class tr4_test extends ev_base_test;
  `uvm_component_utils(tr4_test)
  tr4 s1;
  function new(string name = "tr4_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction
  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    uvm_top.set_timeout(2_000_000_000, 1);
    s1 = tr4::type_id::create("s1");
    s1.start(e.aa.sqr);
    repeat(420000) @(e.aa.drv.vif.drv_cb);
    phase.drop_objection(this);

  endtask

endclass

class tr5_test extends ev_base_test;
  `uvm_component_utils(tr5_test)
  tr5 s1;
  function new(string name = "tr5_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    uvm_top.set_timeout(2_000_000_000, 1);
    s1 = tr5::type_id::create("s1");
    s1.start(e.aa.sqr);
    repeat(420000) @(e.aa.drv.vif.drv_cb);
    phase.drop_objection(this);
  endtask
endclass

class tr_test extends ev_base_test;
  `uvm_component_utils(tr_test)
  tr s1;
  function new(string name = "tr_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    uvm_top.set_timeout(2_000_000_000, 1);
    s1 = tr::type_id::create("s1");
    s1.start(e.aa.sqr);
    repeat(420000) @(e.aa.drv.vif.drv_cb);
    phase.drop_objection(this);
  endtask
endclass

class tr6_test extends ev_base_test;

  `uvm_component_utils(tr6_test)

  tr6 s1;

  function new(string name = "tr6_test", uvm_component parent = null);

    super.new(name, parent);

  endfunction

  task run_phase(uvm_phase phase);

    phase.raise_objection(this);

    uvm_top.set_timeout(2_000_000_000, 1);

    s1 = tr6::type_id::create("s1");

    s1.start(e.aa.sqr);

    repeat(420000) @(e.aa.drv.vif.drv_cb);

    phase.drop_objection(this);

  endtask

endclass

class tr7_test extends ev_base_test;
  `uvm_component_utils(tr7_test)
  tr7 s1;

  function new(string name = "tr7_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);

    phase.raise_objection(this);
    uvm_top.set_timeout(2_000_000_000, 1);
    s1 = tr7::type_id::create("s1");
    s1.start(e.aa.sqr);
    repeat(51350000) @(e.aa.drv.vif.drv_cb);
    phase.drop_objection(this);

  endtask

endclass

class tr8_test extends ev_base_test;

  `uvm_component_utils(tr8_test)
  tr8 s1;
  function new(string name = "tr8_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    uvm_top.set_timeout(2_000_000_000, 1);
    s1 = tr8::type_id::create("s1");
    s1.start(e.aa.sqr);
    repeat(420000) @(e.aa.drv.vif.drv_cb);
    phase.drop_objection(this);
  endtask
endclass

class tr9_test extends ev_base_test;
  `uvm_component_utils(tr9_test)
  tr9 s1;
  function new(string name = "tr9_test", uvm_component parent = null);

    super.new(name, parent);

  endfunction

  task run_phase(uvm_phase phase);

    phase.raise_objection(this);

    uvm_top.set_timeout(2_000_000_000, 1);

    s1 = tr9::type_id::create("s1");

    s1.start(e.aa.sqr);

    repeat(420000) @(e.aa.drv.vif.drv_cb);

    phase.drop_objection(this);

  endtask

endclass

class tr10_test extends ev_base_test;

  `uvm_component_utils(tr10_test)

  tr10 s1;

  function new(string name = "tr10_test", uvm_component parent = null);

    super.new(name, parent);

  endfunction

  task run_phase(uvm_phase phase);

    phase.raise_objection(this);

    uvm_top.set_timeout(2_000_000_000, 1);

    s1 = tr10::type_id::create("s1");

    s1.start(e.aa.sqr);

    repeat(25175000) @(e.aa.drv.vif.drv_cb);

    phase.drop_objection(this);

  endtask

endclass

class tr11_test extends ev_base_test;
  `uvm_component_utils(tr11_test)

  tr11 s1;
  function new(string name = "tr11_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    uvm_top.set_timeout(2_000_000_000, 1);
    s1 = tr11::type_id::create("s1");
    s1.start(e.aa.sqr);
    repeat(50351000) @(e.aa.drv.vif.drv_cb);
    phase.drop_objection(this);

  endtask

endclass

class tr12_test extends ev_base_test;

  `uvm_component_utils(tr12_test)

  tr12 s1;

  function new(string name = "tr12_test", uvm_component parent = null);

    super.new(name, parent);

  endfunction

  task run_phase(uvm_phase phase);

    phase.raise_objection(this);

    uvm_top.set_timeout(2_000_000_000, 1);

    s1 = tr12::type_id::create("s1");

    s1.start(e.aa.sqr);

    repeat(420000) @(e.aa.drv.vif.drv_cb);

    phase.drop_objection(this);

  endtask

endclass

class tr13_test extends ev_base_test;

  `uvm_component_utils(tr13_test)

  tr13 s1;

  function new(string name = "tr13_test", uvm_component parent = null);

    super.new(name, parent);

  endfunction

  task run_phase(uvm_phase phase);

    phase.raise_objection(this);
    uvm_top.set_timeout(2_000_000_000, 1);
    s1 = tr13::type_id::create("s1");
    s1.start(e.aa.sqr);
    repeat(75525000) @(e.aa.drv.vif.drv_cb);

    phase.drop_objection(this);

  endtask

endclass
 
class tr14_test extends ev_base_test;
  `uvm_component_utils(tr14_test)
  tr1 s1;
  tr2 s2;
  function new(string name = "tr14_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);

    phase.raise_objection(this);
    uvm_top.set_timeout(2_000_000_000, 1);
    s1 = tr1::type_id::create("s1");
    s2 = tr2::type_id::create("s2");
    s2.start(e.aa.sqr);
    repeat(50350000) @(e.aa.drv.vif.drv_cb);
    s1.start(e.aa.sqr);
    repeat(420000) @(e.aa.drv.vif.drv_cb);
    phase.drop_objection(this);
  endtask

endclass
 
class tr15_test extends ev_base_test;

  `uvm_component_utils(tr15_test)

  tr15 s1;

  function new(string name = "tr15_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction
  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    uvm_top.set_timeout(2147483647, 1);
    s1 = tr15::type_id::create("s1");
    s1.start(e.aa.sqr);
    repeat(55000000) @(e.aa.drv.vif.drv_cb);
    phase.drop_objection(this);
  endtask

endclass

class tr16_test extends ev_base_test;

  `uvm_component_utils(tr16_test)
  tr16 s1;
  function new(string name = "tr16_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    uvm_top.set_timeout(2147483647, 1);
    s1 = tr16::type_id::create("s1");
    s1.start(e.aa.sqr);

    repeat(50351000) @(e.aa.drv.vif.drv_cb);
    phase.drop_objection(this);
  endtask

endclass

class tr17_test extends ev_base_test;

  `uvm_component_utils(tr17_test)

  tr14 s1;

  function new(string name = "tr17_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    uvm_top.set_timeout(2147483647, 1);
    s1 = tr14::type_id::create("s1");
    s1.start(e.aa.sqr);
    repeat(420000) @(e.aa.drv.vif.drv_cb);
    phase.drop_objection(this);
  endtask

endclass

// 517510 iterations: larger timeout, adjust to your clock period

class tr_err_test extends ev_base_test;
  `uvm_component_utils(tr_err_test)
  tr_err s1;
  function new(string name = "tr_err_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    set_type_override("ev_driver","error_driver");
    super.build_phase(phase);
  endfunction  

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    uvm_top.set_timeout(20_000_000_000, 1);
    s1 = tr_err::type_id::create("s1");
    s1.start(e.aa.sqr);
    repeat(420000) @(e.aa.drv.vif.drv_cb);
    phase.drop_objection(this);

  endtask

endclass


class cc2_test extends ev_base_test;

  `uvm_component_utils(cc2_test)

  cc2 s1;

  function new(string name = "cc2_test", uvm_component parent = null);

    super.new(name, parent);

  endfunction

  task run_phase(uvm_phase phase);

    phase.raise_objection(this);

    uvm_top.set_timeout(2_000_000_000, 1);

    s1 = cc2::type_id::create("s1");

    s1.start(e.aa.sqr);

    repeat(420000) @(e.aa.drv.vif.drv_cb);

    phase.drop_objection(this);

  endtask

endclass

class cc7a_test extends ev_base_test;

  `uvm_component_utils(cc7a_test)

  cc7a s1;

  function new(string name = "cc7a_test", uvm_component parent = null);

    super.new(name, parent);

  endfunction

  task run_phase(uvm_phase phase);

    phase.raise_objection(this);

    uvm_top.set_timeout(2_000_000_000, 1);

    s1 = cc7a::type_id::create("s1");

    s1.start(e.aa.sqr);

    repeat(420000) @(e.aa.drv.vif.drv_cb);

    phase.drop_objection(this);

  endtask

endclass

class cc7b_test extends ev_base_test;

  `uvm_component_utils(cc7b_test)

  cc7b s1;

  function new(string name = "cc7b_test", uvm_component parent = null);

    super.new(name, parent);

  endfunction

  task run_phase(uvm_phase phase);

    phase.raise_objection(this);

    uvm_top.set_timeout(2_000_000_000, 1);

    s1 = cc7b::type_id::create("s1");

    s1.start(e.aa.sqr);

    repeat(420000) @(e.aa.drv.vif.drv_cb);

    phase.drop_objection(this);

  endtask

endclass


class err1_test extends ev_base_test;

  `uvm_component_utils(err1_test)

  err1 s1;

  function new(string name = "err1_test", uvm_component parent = null);

    super.new(name, parent);

  endfunction

  task run_phase(uvm_phase phase);

    phase.raise_objection(this);

    uvm_top.set_timeout(2_000_000_000, 1);

    s1 = err1::type_id::create("s1");

    s1.start(e.aa.sqr);

    repeat(420000) @(e.aa.drv.vif.drv_cb);

    phase.drop_objection(this);

  endtask

endclass

class err2_test extends ev_base_test;

  `uvm_component_utils(err2_test)

  err2 s1;

  function new(string name = "err2_test", uvm_component parent = null);

    super.new(name, parent);

  endfunction

  task run_phase(uvm_phase phase);

    phase.raise_objection(this);

    uvm_top.set_timeout(2_000_000_000, 1);

    s1 = err2::type_id::create("s1");

    s1.start(e.aa.sqr);

    repeat(420000) @(e.aa.drv.vif.drv_cb);

    phase.drop_objection(this);

  endtask

endclass

class err3_test extends ev_base_test;
  `uvm_component_utils(err3_test)
  err3 s1;
  function new(string name = "err3_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction
  task run_phase(uvm_phase phase);

    phase.raise_objection(this);

    uvm_top.set_timeout(2_000_000_000, 1);

    s1 = err3::type_id::create("s1");

    s1.start(e.aa.sqr);

    repeat(420000) @(e.aa.drv.vif.drv_cb);

    phase.drop_objection(this);

  endtask

endclass


class new_test extends ev_base_test;

  `uvm_component_utils(new_test)
  news s1;
  function new(string name = "new_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction
  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    uvm_top.set_timeout(2_000_000_000, 1);
    s1 = news::type_id::create("s1");
    s1.start(e.aa.sqr);
    repeat(420000) @(e.aa.drv.vif.drv_cb);
    phase.drop_objection(this);
  endtask
endclass

class auth_bd_test extends ev_base_test;
  `uvm_component_utils(auth_bd_test)
  bd s1;
  bit [7:0]    bd_val     = 8'h01;     
  bit          bd_done;
 virtual ev_interface vif;
  function new(string name = "auth_bd_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction

 function void build_phase(uvm_phase phase);
  super.build_phase(phase);
  if (!uvm_config_db#(virtual ev_interface)::get(this, "", "vif", vif))
    `uvm_fatal("TEST", "no interface handle ")
endfunction

  task backdoor_in_auth(bit [7:0] val);
    uvm_hdl_data_t st;
    do begin
      @(negedge vif.clk);
      if (!uvm_hdl_read("top.dut.state", st))
        `uvm_fatal("BD", "cannot read top.dut.state")
    end while (st[2:0] !== 3'd2);                     

    if (!uvm_hdl_deposit("top.dut.two_FF.clean_out", val))
      `uvm_fatal("BD", "cannot write clean_out")

    e.scb.pend_val = val;                              // tell the scoreboard model
    e.scb.pend_en  = 1;
    bd_done        = 1;
  endtask

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    uvm_top.set_timeout(2_000_000_000, 1);

    s1 = bd::type_id::create("s1");

    fork
      backdoor_in_auth(bd_val);          // waits for AUTH in the background
    join_none

    s1.start(e.aa.sqr);                  // ui_in = 1 : IDLE -> CONNECTED

    repeat (420000) @(e.aa.drv.vif.drv_cb);   // keep running so the new state is on screen

    phase.drop_objection(this);
  endtask

  function void end_of_elaboration_phase(uvm_phase phase);
    super.end_of_elaboration_phase(phase);
    uvm_top.print_topology();
  endfunction
endclass


class auth_to_connected_test extends auth_bd_test;
  `uvm_component_utils(auth_to_connected_test)

  function new(string name = "auth_to_connected_test", uvm_component parent = null);
    super.new(name, parent);
    bd_val = 8'h01;
  endfunction
endclass


class auth_to_fault_test extends auth_bd_test;
  `uvm_component_utils(auth_to_fault_test)

  function new(string name = "auth_to_fault_test", uvm_component parent = null);
    super.new(name, parent);
    bd_val = 8'h23;
  endfunction
endclass 

class con_rst_test extends ev_base_test;
  `uvm_component_utils(con_rst_test)

  connect_rst s1;

  function new(string name = "con_rst_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    uvm_top.set_timeout(2_000_000_000, 1);
    s1 = connect_rst::type_id::create("s1");
    s1.start(e.aa.sqr);
    phase.drop_objection(this);
  endtask
endclass

class auth_rst_test extends ev_base_test;
  `uvm_component_utils(auth_rst_test)

  auth_rst s1;

  function new(string name = "auth_rst_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    uvm_top.set_timeout(2_000_000_000, 1);
    s1 = auth_rst::type_id::create("s1");
    s1.start(e.aa.sqr);
    phase.drop_objection(this);
  endtask
endclass

class pre_rst_test extends ev_base_test;
  `uvm_component_utils(pre_rst_test)

  pre_rst s1;

  function new(string name = "pre_rst_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    uvm_top.set_timeout(2_000_000_000, 1);
    s1 = pre_rst::type_id::create("s1");
    s1.start(e.aa.sqr);
    phase.drop_objection(this);
  endtask
endclass

class char_rst_test extends ev_base_test;
  `uvm_component_utils(char_rst_test)

  char_rst s1;

  function new(string name = "char_rst_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    uvm_top.set_timeout(2_000_000_000, 1);
    s1 = char_rst::type_id::create("s1");
    s1.start(e.aa.sqr);
    phase.drop_objection(this);
  endtask
endclass
