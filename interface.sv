interface ev_interface(input clk);
  logic rst_n;
  logic ena;
  logic [7:0]uio_in;
  logic [7:0]uio_out;
  logic [7:0]ui_in;
  logic [7:0]uio_oe;
  logic [7:0]uo_out;
  clocking drv_cb @(posedge clk);
    default input #1 output #0;
    output rst_n,ena,ui_in;
  endclocking 
  clocking mon_cb @(posedge clk);
    default input #1 output #0;
    input rst_n,ena,uio_in,uio_out,uio_oe,ui_in,uo_out;
  endclocking
  modport drv_mp(clocking drv_cb);
    modport mon_mp(clocking mon_cb);

property p1;
  @(posedge clk) (rst_n === 1'b0)[*3] |-> (uo_out === 8'b1000_1000);
endproperty
assert_reset: assert property (p1);

property p2;
        @(posedge clk) disable iff (rst_n !== 1'b1)
        (uio_out === 8'h00 && uio_oe === 8'h00);
    endproperty
uio_out_uio_oe_tied_0: assert property (p2);


property p3;
  @(posedge clk) disable iff (rst_n !== 1'b1)
  (!uo_out[7] || !uo_out[3]) |-> ((uo_out & 8'h77) === 8'h00);
endproperty
blank_space: assert property (p3);


endinterface
