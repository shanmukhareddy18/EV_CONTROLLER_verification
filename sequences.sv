class my_seq extends uvm_sequence #(ev_seq_item);
  `uvm_object_utils(my_seq)
  function new(string name = "my_seq");
    super.new(name);
  endfunction
endclass
 

class tr1 extends my_seq;
  `uvm_object_utils(tr1)
  function new(string name = "tr1");
    super.new(name);
  endfunction
  task body();
    req = ev_seq_item::type_id::create("req");
    start_item(req);
    if(!req.randomize() with {ui_in == 0;}) `uvm_fatal(get_type_name(),"TR4 Randomization Failed");
    finish_item(req);
  endtask
endclass


class tr2 extends my_seq;
  `uvm_object_utils(tr2)
  function new(string name = "tr3");
    super.new(name);
  endfunction
  task body();
    req = ev_seq_item::type_id::create("req");
    start_item(req);
    if(!req.randomize() with {ui_in ==33;}) `uvm_fatal(get_type_name(),"TR4 Randomization Failed");
    finish_item(req);
  endtask
endclass

 

//emergency stop 
class tr3 extends my_seq;
  `uvm_object_utils(tr3)
  function new(string name = "tr3");
    super.new(name);
  endfunction
  task body();
    req = ev_seq_item::type_id::create("req");
    start_item(req);
    if(!req.randomize() with {ui_in == 3;}) `uvm_fatal(get_type_name(),"TR4 Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {ui_in == 1;}) `uvm_fatal(get_type_name(),"TR4 Randomization Failed");
    finish_item(req);
     start_item(req);
    if(!req.randomize() with {ui_in == 15;}) `uvm_fatal(get_type_name(),"TR4 Randomization Failed");
    finish_item(req);
  endtask
endclass

class tr4 extends my_seq; //idle
  `uvm_object_utils(tr4)
  function new(string name = "tr4");
    super.new(name);
  endfunction
  task body();
    req = ev_seq_item::type_id::create("req");
    start_item(req);
    if(!req.randomize() with {ui_in == 224;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);
  endtask
endclass

class tr5 extends my_seq; //connected
  `uvm_object_utils(tr5)
  function new(string name = "tr5");
    super.new(name);
  endfunction
  task body();
    req = ev_seq_item::type_id::create("req");
    start_item(req);
    if(!req.randomize() with {ui_in == 1;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {ui_in == 225;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);
  endtask
endclass

class tr extends my_seq; //auth
  `uvm_object_utils(tr)
  function new(string name = "tr");
    super.new(name);
  endfunction
  task body();
    req = ev_seq_item::type_id::create("req");
    start_item(req);
    if(!req.randomize() with {ui_in == 3;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {ui_in == 225;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);
  endtask
endclass

class tr6 extends my_seq; //precharge
  `uvm_object_utils(tr6)
  function new(string name = "tr6");
    super.new(name);
  endfunction
  task body();
    req = ev_seq_item::type_id::create("req");
    start_item(req);
    if(!req.randomize() with {ui_in == 3;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {ui_in == 1;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {ui_in == 227;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);
  endtask
endclass

class tr7 extends my_seq; //charging
  `uvm_object_utils(tr7)
  function new(string name = "tr7");
    super.new(name);
  endfunction
  task body();
    req = ev_seq_item::type_id::create("req");
    
    start_item(req);
    if(!req.randomize() with {ui_in == 3;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);
    
    start_item(req);												
    if(!req.randomize() with {ui_in == 5;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);
 
    start_item(req);													     if(!req.randomize() with {ui_in == 255;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);
    
    start_item(req);                                                                                                    
    if(!req.randomize() with {ui_in == 0;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);
  endtask
endclass

class tr8 extends my_seq;//complete
  `uvm_object_utils(tr8)
  function new(string name = "tr8");
    super.new(name);
  endfunction
  task body();
    req = ev_seq_item::type_id::create("req");
    start_item(req);
    if(!req.randomize() with {ui_in == 3;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);

    start_item(req);
    if(!req.randomize() with {ui_in == 21;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);

    start_item(req);
    if(!req.randomize() with {ui_in == 247;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);
  endtask
endclass 

class tr9 extends my_seq;
  `uvm_object_utils(tr9)
  function new(string name = "tr9");
    super.new(name);
  endfunction
  task body();
    req = ev_seq_item::type_id::create("req");
    start_item(req);
    if(!req.randomize() with {ui_in == 1;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {ui_in == 3;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {ui_in == 1;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {ui_in == 7;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {ui_in == 23;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {ui_in == 0;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);
  endtask
endclass

class tr10 extends my_seq;// no need
  `uvm_object_utils(tr10)
  function new(string name = "tr10");
    super.new(name);
  endfunction
  task body();
    req = ev_seq_item::type_id::create("req");
    start_item(req);
    if(!req.randomize() with {ui_in == 3;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {ui_in == 21;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);
  endtask
endclass

class tr11 extends my_seq; // plugout and plug in 2sec in fault 
  `uvm_object_utils(tr11)
  function new(string name = "tr11");
    super.new(name);
  endfunction
  task body();
    req = ev_seq_item::type_id::create("req");
    start_item(req);
    if(!req.randomize() with {ui_in == 33;}) `uvm_fatal(get_type_name(),"TR31 1st Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {ui_in == 0;}) `uvm_fatal(get_type_name(),"TR31 2nd Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {ui_in == 1;}) `uvm_fatal(get_type_name(),"TR31 2nd Randomization Failed");
    finish_item(req);
  endtask
endclass

class tr12 extends my_seq;//emergency and precharge_done 
  `uvm_object_utils(tr12)
  function new(string name = "tr12");
    super.new(name);
  endfunction
  task body();
    req = ev_seq_item::type_id::create("req");
     start_item(req);
    if(!req.randomize() with {ui_in == 3;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {ui_in == 1;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {ui_in == 15;}) `uvm_fatal(get_type_name(),"TR32 2nd Randomization Failed");
    finish_item(req);
  endtask
endclass

class tr13 extends my_seq;// no need
  `uvm_object_utils(tr13)
  function new(string name = "tr13");
    super.new(name);
  endfunction
  task body();
    req = ev_seq_item::type_id::create("req");
    start_item(req);
    if(!req.randomize() with {ui_in == 3;}) `uvm_fatal(get_type_name(),"TR33 1st Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {ui_in == 5;}) `uvm_fatal(get_type_name(),"TR33 1st Randomization Failed");
    finish_item(req);
  endtask
endclass

class tr14 extends my_seq;// plug remove in complete
  `uvm_object_utils(tr14)
  function new(string name = "tr14");
    super.new(name);
  endfunction
  task body();
    req = ev_seq_item::type_id::create("req");
    repeat(5)begin
     start_item(req);
    if(!req.randomize() with {ui_in == 3;}) `uvm_fatal(get_type_name(),"TR33 1st Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {ui_in == 21;}) `uvm_fatal(get_type_name(),"TR33 1st Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {ui_in == 0;}) `uvm_fatal(get_type_name(),"TR33 1st Randomization Failed");
    finish_item(req);
    end
  endtask
endclass

class tr15 extends my_seq; //charging bar
  `uvm_object_utils(tr15)
  function new(string name = "tr15");
    super.new(name);
  endfunction
  task body();
    req = ev_seq_item::type_id::create("req");
     start_item(req);
    if(!req.randomize() with {ui_in == 3;}) `uvm_fatal(get_type_name(),"TR33 1st Randomization Failed");
    finish_item(req);

    start_item(req);
    if(!req.randomize() with {ui_in == 5;}) `uvm_fatal(get_type_name(),"TR33 1st Randomization Failed");
    finish_item(req);
  endtask
endclass

class tr16 extends my_seq;// plugout before 2sec in fault
  `uvm_object_utils(tr16)
  function new(string name = "tr16");
    super.new(name);
  endfunction
  task body();
    req = ev_seq_item::type_id::create("req");
    start_item(req);
    if(!req.randomize() with {ui_in == 33;}) `uvm_fatal(get_type_name(),"TR33 1st Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {ui_in == 0;}) `uvm_fatal(get_type_name(),"TR33 1st Randomization Failed");
    finish_item(req);
  endtask
endclass
 
class tr_err extends my_seq; // not holding input for debounce time
  `uvm_object_utils(tr_err)
  function new(string name = "tr_err");
    super.new(name);
  endfunction
  task body();
    req = ev_seq_item::type_id::create("req");
    repeat(517510)begin
    start_item(req);
    if(!req.randomize() with {ui_in[0] == 1;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);end
  endtask
endclass
 
class cc1a extends my_seq;//OV+OC+OT
  `uvm_object_utils(cc1a)
  function new(string name = "cc1a");
    super.new(name);
  endfunction
  task body();
    req = ev_seq_item::type_id::create("req");
    start_item(req);
    if(!req.randomize() with {ui_in == 3;}) `uvm_fatal(get_type_name(),"TR4 Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {ui_in == 5;}) `uvm_fatal(get_type_name(),"TR4 Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {ui_in == 231;}) `uvm_fatal(get_type_name(),"TR4 Randomization Failed");
    finish_item(req);
  endtask
endclass

class cc2 extends my_seq;//emergency and battery full
  `uvm_object_utils(cc2)
  function new(string name = "cc2");
    super.new(name);
  endfunction
  task body();
    req = ev_seq_item::type_id::create("req");
   start_item(req);
    if(!req.randomize() with {ui_in == 3;}) `uvm_fatal(get_type_name(),"TR4 Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {ui_in == 5;}) `uvm_fatal(get_type_name(),"TR4 Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {ui_in == 31;}) `uvm_fatal(get_type_name(),"TR4 Randomization Failed");
    finish_item(req);
  endtask
endclass

class cc7a extends my_seq;//emergency stop in connected
  `uvm_object_utils(cc7a)
  function new(string name = "cc7a");
    super.new(name);
  endfunction
  task body();
    req = ev_seq_item::type_id::create("req");
    start_item(req);
    if(!req.randomize() with {ui_in == 1;}) `uvm_fatal(get_type_name(),"TR4 Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {ui_in == 9;}) `uvm_fatal(get_type_name(),"TR4 Randomization Failed");
    finish_item(req);
  endtask
endclass

class cc7b extends my_seq;// emergency stop in precharge
  `uvm_object_utils(cc7b)
  function new(string name = "cc7b");
    super.new(name);
  endfunction
  task body();
    req = ev_seq_item::type_id::create("req");
    start_item(req);
    if(!req.randomize() with {ui_in == 3;}) `uvm_fatal(get_type_name(),"TR4 Randomization Failed");
    finish_item(req);

     start_item(req);
    if(!req.randomize() with {ui_in == 1;}) `uvm_fatal(get_type_name(),"TR4 Randomization Failed");
    finish_item(req);

    start_item(req);
    if(!req.randomize() with {ui_in == 9;}) `uvm_fatal(get_type_name(),"TR4 Randomization Failed");
    finish_item(req);
  endtask
endclass

class err1 extends my_seq;// VO in connected
  `uvm_object_utils(err1)
  function new(string name = "err1");
    super.new(name);
  endfunction
  task body();
    req = ev_seq_item::type_id::create("req");
    start_item(req);
    if(!req.randomize() with {ui_in == 1;}) `uvm_fatal(get_type_name(),"TR4 Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {ui_in == 32;}) `uvm_fatal(get_type_name(),"TR4 Randomization Failed");
    finish_item(req);
  endtask
endclass

class err2 extends my_seq;// OC in auth
  `uvm_object_utils(err2)
  function new(string name = "err2");
    super.new(name);
  endfunction
  task body();
    req = ev_seq_item::type_id::create("req");
    start_item(req);
    if(!req.randomize() with {ui_in == 3;}) `uvm_fatal(get_type_name(),"TR4 Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {ui_in == 65;}) `uvm_fatal(get_type_name(),"TR4 Randomization Failed");
    finish_item(req);
  endtask
endclass

class err3 extends my_seq;// OT in charging
  `uvm_object_utils(err3)
  function new(string name = "err3");
    super.new(name);
  endfunction
  task body();
    req = ev_seq_item::type_id::create("req");
    start_item(req);
    if(!req.randomize() with {ui_in == 3;}) `uvm_fatal(get_type_name(),"TR4 Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {ui_in == 5;}) `uvm_fatal(get_type_name(),"TR4 Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {ui_in == 135;}) `uvm_fatal(get_type_name(),"TR4 Randomization Failed");
    finish_item(req);
  endtask
endclass


class bd extends my_seq;
  `uvm_object_utils(bd)
  function new(string name = "bd");
    super.new(name);
  endfunction
  task body();
    req = ev_seq_item::type_id::create("req");
    start_item(req);
    if(!req.randomize() with {ui_in == 3;}) `uvm_fatal(get_type_name(),"TR4 Randomization Failed");
    finish_item(req); 
 endtask
endclass

class news extends my_seq;
  `uvm_object_utils(news)
  function new(string name = "news");
    super.new(name);
  endfunction
  task body();
    req = ev_seq_item::type_id::create("req");
    start_item(req);
    if(!req.randomize() with {ui_in == 3;}) `uvm_fatal(get_type_name(),"TR4 Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {ui_in == 1;}) `uvm_fatal(get_type_name(),"TR4 Randomization Failed");
    finish_item(req);
 endtask
endclass

class connect_rst extends my_seq;// no need
  `uvm_object_utils(connect_rst)
  function new(string name = "connect_rst");
    super.new(name);
  endfunction
  task body();
    req = ev_seq_item::type_id::create("connect_rst");
    start_item(req);
    if(!req.randomize() with {ui_in == 1; rst==1;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {rst==0;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);
  endtask
endclass

class auth_rst extends my_seq;// no need
  `uvm_object_utils(auth_rst)
  function new(string name = "auth_rst");
    super.new(name);
  endfunction
  task body();
    req = ev_seq_item::type_id::create("req");
    start_item(req);
    if(!req.randomize() with {ui_in == 3; rst==1;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {rst == 0;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);
  endtask
endclass


class pre_rst extends my_seq;// no need
  `uvm_object_utils(pre_rst)
  function new(string name = "pre_rst");
    super.new(name);
  endfunction
  task body();
    req = ev_seq_item::type_id::create("req");
    start_item(req);
    if(!req.randomize() with {ui_in == 3; rst==1;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {ui_in == 1; rst==1;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {rst == 0;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);
  endtask
endclass

class char_rst extends my_seq;// no need
  `uvm_object_utils(char_rst)
  function new(string name = "char_rst");
    super.new(name);
  endfunction
  task body();
    req = ev_seq_item::type_id::create("req");
  req = ev_seq_item::type_id::create("req");
    start_item(req);
    if(!req.randomize() with {ui_in == 3; rst==1;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {ui_in == 5; rst==1;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req);
    start_item(req);
    if(!req.randomize() with {rst == 0;}) `uvm_fatal(get_type_name(),"TR9 Randomization Failed");
    finish_item(req); 
 endtask
endclass
