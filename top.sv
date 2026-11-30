`include "ev_pkg.sv"
  `include "two_ff_synchronizer.sv"
  `include "hvsync_generator.sv"
  `include "EV_controller.sv"
  `include "tt_um_EV_Charging_CTRL.sv"
 `include "interface.sv" 
module top;  
  import uvm_pkg::*;  
  import ev_pkg::*;  
  bit clk;  
  bit rst_n;   
   ev_interface ev_vif(clk);  
  tt_um_EV_Charging_CTRL dut(
.ui_in(ev_vif.ui_in),
.uo_out(ev_vif.uo_out),
.uio_in(ev_vif.uio_in),
.uio_out(ev_vif.uio_out),
.uio_oe(ev_vif.uio_oe),
.ena(ev_vif.ena),
.clk(clk),
.rst_n(ev_vif.rst_n)
); 

  initial begin  
    clk = 0;  
    //forever #19.86 clk = ~clk;  
    forever #2 clk = ~clk;  
  end  

  initial begin  
    ev_vif.rst_n = 0;  
    #8;  
    ev_vif.rst_n = 1; 
  end  
  initial begin  
    uvm_config_db#(virtual ev_interface.drv_mp)::set(null, "*", "vif", ev_vif);  
    uvm_config_db#(virtual ev_interface.mon_mp)::set(null, "*", "vif", ev_vif); 
   uvm_config_db#(virtual ev_interface)::set(null, "*", "vif", ev_vif);    
run_test("tr3_test");  
  end  
endmodule  

