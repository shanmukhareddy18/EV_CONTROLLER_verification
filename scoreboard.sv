class ev_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(ev_scoreboard)
  uvm_tlm_analysis_fifo #(ev_seq_item)inp_fifo;
  uvm_tlm_analysis_fifo #(ev_seq_item)out_fifo;

  function new(string name="ev_scoreboard",uvm_component parent);
	super.new(name,parent);
    inp_fifo=new("inp_fifo",this);
    out_fifo=new("out_fifo",this);
 endfunction
  
  ev_seq_item in;
  ev_seq_item out;
  bit [7:0] clean_out;
  int counter;     
  int fault_cnt; 
  typedef enum{idle,connected,auth,precharge,charging,complete,fault} state;
  state pst=idle;
  state nst=idle;
  
  task run_phase(uvm_phase phase);
    forever 
      begin
        inp_fifo.get(in);
        out_fifo.get(out);
        reference();           
        if(in.rst_n)             
          begin
           fault_timer();
           debounce();
           pst=nst;
         end
      end
  endtask
  
  parameter MAX_COUNT = 517502;
  parameter CLK_FREQUENCY = 25175000;
  
  task fault_timer();
    if (pst==fault) 
      begin
        if (fault_cnt < (CLK_FREQUENCY * 2) - 1)
        fault_cnt=fault_cnt + 1;
    end
    else
      fault_cnt=0;
  endtask
  
  task debounce();
    if(in.ui_in != clean_out) 
      begin
         if(counter == MAX_COUNT - 1) 
           begin
             clean_out=in.ui_in;
             counter=0;
           end 
        else 
          begin
            counter=counter+1;
          end
      end 
    else
      counter =0;
  endtask
  
  task reference();
    if(!in.rst_n) begin
       clean_out=0;
      counter=0;
      pst=idle;
      nst=idle;
    end
    else
      begin
        case(pst)  
          idle: begin
            if(clean_out[0]==1)
                   nst=connected;
            else 
              nst=idle;
          end
          connected: begin
            if(clean_out[5] || clean_out[6] || clean_out[7] || !clean_out[0])
              nst = fault;
            else if (clean_out[1] == 1)
              nst = auth;
            else
              nst = connected;
          end
          auth: begin
            if (clean_out[5] || clean_out[6] || clean_out[7] || !clean_out[0])
              nst = fault; 
            else if(clean_out[1:0]==2'b11)
              nst=precharge;
            else if(!clean_out[1])
              nst=connected; 
            else
              nst=auth;
          end

          precharge: begin
            if (clean_out[5] || clean_out[6] || clean_out[7] || !clean_out[0])
              nst=fault; 
            else if (clean_out[2]==1)
              nst=charging;
            else
              nst=precharge;
          end

          charging: begin
            if (clean_out[3]==1 || clean_out[5] || clean_out[6] || clean_out[7] || !clean_out[0])
              nst=fault;
            else if (clean_out[4] == 1)
              nst=complete;
            else
              nst=charging;
          end

          complete: begin
            if (clean_out[0]==0)
              nst=idle;
            else
              nst=complete;
          end

          fault: begin
            if ((fault_cnt == ((CLK_FREQUENCY * 2) - 1)) && (clean_out[0] == 0))
              nst=idle;
            else
              nst=fault;
          end

          default: begin
            nst=idle;
          end

        endcase
      end
endtask

    
endclass

