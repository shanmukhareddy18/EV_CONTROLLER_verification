class ev_seq_item extends uvm_sequence_item;
  `uvm_object_utils(ev_seq_item)
  function new(string name="ev_seq_item");
    super.new(name);
  endfunction
rand  bit rst;
  bit ena;
  bit [7:0]uio_in;
  bit [7:0]uio_out;
  bit [7:0]uio_oe;
  rand bit [7:0]ui_in;
  bit [7:0]uo_out;
constraint c1{
 soft rst==1;
}

endclass
