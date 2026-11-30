class ev_sb extends uvm_scoreboard;
 
  `uvm_component_utils(ev_sb)
 
  uvm_tlm_analysis_fifo #(ev_seq_item) inp_fifo;
  uvm_tlm_analysis_fifo #(ev_seq_item) out_fifo;
 
  ev_seq_item in;
  ev_seq_item out;
 bit       pend_en;
bit [7:0] pend_val;
 
  // VGA expected frame

  bit [7:0] fr[525][800];
 
  // FSM
  typedef enum logic [2:0] {
    idle      = 3'b000,
    connected = 3'b001,
    auth      = 3'b010,
    precharge = 3'b011,
    charging  = 3'b100,
    complete  = 3'b101,
    fault     = 3'b110
  } state;
 
  state pst = idle;
  state nst = idle;
 
  // Input synchronizer and debounce
  bit [7:0] sync_0;
  bit [7:0] sync_1;
  bit [7:0] clean_out;
 
  int unsigned counter;
 
  localparam int unsigned MAX_COUNT = 517500;
  localparam int unsigned CLK_FREQUENCY = 25175000;
  localparam int unsigned FAULT_LIMIT =(CLK_FREQUENCY * 2) - 1;
 
  // Fault counter is deliberately not reset by reset.
  int unsigned fault_cnt;
 
  // VGA animation
  bit [16:0] animation_divider;
  bit [9:0]  animation_counter;
 
  int unsigned pixel_x;
  int unsigned pixel_y;
 
  bit h_aligned;
  bit v_aligned;
 
  bit prev_hsync;
  bit prev_vsync;
 
  // Frame update tracking
  state previous_frame_state;
  bit [9:0] previous_frame_animation;
  bit frame_valid;
 
  function new(string name = "ev_sb",uvm_component parent = null);
    super.new(name, parent);
 
    inp_fifo = new("inp_fifo", this);
    out_fifo = new("out_fifo", this);
 
  endfunction
  // BUILD EXPECTED FRAME
 
  task build_expected_frame();
    bit blink_on;
    blink_on = ((animation_counter % 100) <= 50);
    case (pst)
 
      idle: begin
        fill();
        idle_in();
        add_sync();
      end
 
      connected: begin
        fill();
        connected_in();
        add_sync();
      end
 
      auth: begin
        fill();
        auth_in();
        add_sync();
      end
 
      precharge: begin
        fill();
        precharge_in();
        add_sync();
      end
 
      charging: begin
        fill();
        charging_in();
 
        battery_bar_progress(
          8'hAA,
          animation_counter
        );
 
        add_sync();
      end
 
      complete: begin
        fill();
        complete_in_1_or_2(blink_on);
        add_sync();
      end
 
      fault: begin
        fill();
        fault_in_1_or_2(blink_on);
        add_sync();
      end
 
      default: begin
        fill();
        idle_in();
        add_sync();
      end
 
    endcase
 
    previous_frame_state      = pst;
    previous_frame_animation  = animation_counter;
    frame_valid               = 1'b1;
 
  endtask
 
  // BATTERY BAR FOR CHARGING
 
  task battery_bar_progress(
    input bit [7:0] color,
    input int unsigned end_x
  );
 
    for (int i = 210; i < 251; i++) begin
      for (int j = 30; j <= 611; j++) begin
        if ((end_x >= 30) && (j <= end_x))
          fr[i][j] = color;
        else
          fr[i][j] = 8'h88;
      end
    end
  endtask
 
 
  // COMPLETE BAR
 
  task complete_in_1_or_2(input bit blink_on);
 
    if (blink_on)
      complete_in_1();
    else
      complete_in_2();
 
  endtask
 
 
  // FAULT BAR
 
  task fault_in_1_or_2(input bit blink_on);
 
    if (blink_on)
      fault_in_1();
    else
      fault_in_2();
 
  endtask
 
 
  // PIXEL COMPARISON
  task compare_pixel(input bit [7:0] actual_pixel);
 
  if (actual_pixel !== fr[pixel_y][pixel_x]) begin
    `uvm_error("VGA_MISMATCH",
       $sformatf(
        "state=%0d X=%0d Y=%0d Expected=%02h Actual=%02h",
        pst,
        pixel_x,
        pixel_y,
        fr[pixel_y][pixel_x],
        actual_pixel
      )
    )
  end  
  /* else
      `uvm_info("VGA_MATCH",
      $sformatf(
        "state=%0d X=%0d Y=%0d Expected=%02h Actual=%02h",
        pst,
        pixel_x,
        pixel_y,
        fr[pixel_y][pixel_x],
        actual_pixel
      ),UVM_LOW
    )*/ 
 
  // Advance independently of DUT sync signals.
  if (pixel_x == 799) begin
    pixel_x = 0;
 
    if (pixel_y == 524)
      pixel_y = 0;
    else
      pixel_y++;
  end
  else begin
    pixel_x++;
  end
 
endtask
 
  // FSM NEXT STATE
 
  task calculate_next_state();
    nst = pst;
 
    case (pst)
 
      idle: begin
 
        if (clean_out[0])
          nst = connected;
 
      end
 
      connected: begin
 
        if (clean_out[5] ||
            clean_out[6] ||
            clean_out[7] ||
            !clean_out[0])
          nst = fault;
 
        else if (clean_out[1])
          nst = auth;
 
      end
 
      auth: begin
 
        if (clean_out[5] ||
            clean_out[6] ||
            clean_out[7] ||
            !clean_out[0])
          nst = fault;
 
        else if (clean_out[1:0] == 2'b01)
          nst = precharge;
 
 
      end
 
      precharge: begin
 
        if (clean_out[5] ||
            clean_out[6] ||
            clean_out[7] ||
            !clean_out[0])
          nst = fault;
 
        else if (clean_out[2])
          nst = charging;
 
      end
 
      charging: begin
 
        if (clean_out[3] ||
            clean_out[5] ||
            clean_out[6] ||
            clean_out[7] ||
            !clean_out[0])
          nst = fault;
 
        else if (clean_out[4])
          nst = complete;
 
      end
 
      complete: begin
 
        if (!clean_out[0])
          nst = idle;
 
      end
 
      fault: begin
 
        if ((fault_cnt == FAULT_LIMIT) &&
            !clean_out[0])
          nst = idle;
 
      end
 
      default: begin
        nst = idle;
      end
 
    endcase
 
  endtask
 
  // CLOCK-CYCLE REFERENCE MODEL
 
  task clock_reference();
 
    state old_state;
 
    bit [7:0] old_clean;
    bit [7:0] old_sync_0;
    bit [7:0] old_sync_1;
 
    int unsigned old_fault_cnt;
    bit [16:0] old_animation_divider;
    bit [9:0] old_animation_counter;
   if (pend_en) begin
    clean_out = pend_val;
    pend_en   = 0;
  end 
    // Save all old values.
    // These represent values before the current clock edge.
    old_state              = pst;
    old_clean              = clean_out;
    old_sync_0             = sync_0;
    old_sync_1             = sync_1;
    old_fault_cnt          = fault_cnt;
    old_animation_divider = animation_divider;
    old_animation_counter = animation_counter;
 
 
    // 1. FSM reads OLD clean_out and OLD fault counter
 
    calculate_next_state();
 
 
    // 2. Two-stage synchronizer
 
    sync_0 = in.ui_in;
    sync_1 = old_sync_0;
 
 
    // 3. Debounce reads OLD sync_1
 
    if (old_sync_1 != old_clean) begin
 
      if (counter == MAX_COUNT - 1) begin
        clean_out = old_sync_1;
        counter = 0;
      end
      else begin
        counter++;
      end
 
    end
    else begin
      counter = 0;
    end
 
 
    // 4. Fault timer
 
    if (old_state == fault) begin
 
      if (old_fault_cnt < FAULT_LIMIT)
        fault_cnt = old_fault_cnt + 1;
 
    end
    else begin
      fault_cnt = 0;
    end
 
 
    // 5. Animation divider and animation counter
 
    if ((old_state == charging) ||
        (old_state == complete) ||
        (old_state == fault)) begin
 
      animation_divider = old_animation_divider + 1'b1;
 
      if (old_animation_divider == 17'd1) begin
 
        if (old_animation_counter >= 611)
          animation_counter = 30;
        else
          animation_counter = old_animation_counter + 1'b1;
 
      end
 
    end
    else begin
      animation_divider = 0;
    end
    // 6. Update FSM state
    pst = nst;
    // 7. Rebuild frame only when needed
 
    if (!frame_valid ||
        (previous_frame_state != pst) ||
        (previous_frame_animation != animation_counter)) begin
 
      build_expected_frame();
 
    end
 
  endtask
 
 
  // RESET MODEL
 
  task reset_reference();
 
    sync_0          = 0;
    sync_1          = 0;
    clean_out       = 0;
    counter         = 0;
 
    pst             = idle;
    nst             = idle;
 
    animation_divider = 0;
    animation_counter = 0;
 
    // Fault counter is intentionally not reset.
 
    h_aligned = 0;
    v_aligned = 0;
 
    pixel_x = 0;
    pixel_y = 0;
 
    prev_hsync = 1;
    prev_vsync = 1;
 
    frame_valid = 0;
 
  endtask
 
 
  // RUN PHASE
 
  task run_phase(uvm_phase phase);
 
    forever begin
 
      // One input and one output transaction per pixel clock.
      inp_fifo.get(in);
      out_fifo.get(out);
 
      if (!in.rst) begin
 
        reset_reference();
 
      end
      else begin
 
        // First frame after reset is IDLE.
        if (!frame_valid)
          build_expected_frame();
 
        // Compare the output for the current clock.
        compare_pixel(out.uo_out);
 
        // Then advance the reference model to the next clock.
        clock_reference();
 
      end
 
    end
 
  endtask
 
 
  // Remove the old generate_* tasks if they conflict.
  // --------------------------------------------------
 
  function void idle_in();
 
  bit queue[$] = '{
    1,1,1,1,1,0,1,1,1,1,0,0,1,0,0,0,0,0,1,1,1,1,1,0,
    0,0,1,0,0,0,1,0,0,0,1,0,1,0,0,0,0,0,1,0,0,0,0,0,
    0,0,1,0,0,0,1,0,0,0,1,0,1,0,0,0,0,0,1,0,0,0,0,0,
    0,0,1,0,0,0,1,0,0,0,1,0,1,0,0,0,0,0,1,1,1,1,0,0,
    0,0,1,0,0,0,1,0,0,0,1,0,1,0,0,0,0,0,1,0,0,0,0,0,
    0,0,1,0,0,0,1,0,0,0,1,0,1,0,0,0,0,0,1,0,0,0,0,0,
    1,1,1,1,1,0,1,1,1,1,0,0,1,1,1,1,1,0,1,1,1,1,1,0
  };
 
  bit q;
 
  for(int i=50; i<92; i=i+6)
    for(int j=248; j<392; j=j+6) begin
      q=queue.pop_front();
      draw_pixel(q,i,j);
    end
 
  // IDLE indicator
    for(int i=150;i<181;i++)
      for(int j=40;j<81;j++)
        fr[i][j]=8'hFF;
 
endfunction
 
 
function void auth_in();
 
  bit queue[$] = '{
    0,1,1,1,0,0,1,0,0,0,1,0,1,1,1,1,1,0,1,0,0,0,1,0,
    1,0,0,0,1,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,
    1,0,0,0,1,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,
    1,1,1,1,1,0,1,0,0,0,1,0,0,0,1,0,0,0,1,1,1,1,1,0,
    1,0,0,0,1,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,
    1,0,0,0,1,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,
    1,0,0,0,1,0,0,1,1,1,0,0,0,0,1,0,0,0,1,0,0,0,1,0
  };
 
  bit q;
 
  for(int i=50; i<92; i=i+6)
    for(int j=248; j<392; j=j+6) begin
      q=queue.pop_front();
      draw_pixel(q,i,j);
    end
 
  // AUTH indicator
  for(int i=150;i<181;i++)
    for(int j=360;j<401;j++)
      fr[i][j]=8'hFF;
 
endfunction
 
 
function void fault_in_1();
 
  bit queue[$] = '{
    1,1,1,1,1,0,0,1,1,1,0,0,1,0,0,0,1,0,1,0,0,0,0,0,1,1,1,1,1,0,
    1,0,0,0,0,0,1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,0,0,0,0,0,1,0,0,0,
    1,0,0,0,0,0,1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,0,0,0,0,0,1,0,0,0,
    1,1,1,1,0,0,1,1,1,1,1,0,1,0,0,0,1,0,1,0,0,0,0,0,0,0,1,0,0,0,
    1,0,0,0,0,0,1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,0,0,0,0,0,1,0,0,0,
    1,0,0,0,0,0,1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,0,0,0,0,0,1,0,0,0,
    1,0,0,0,0,0,1,0,0,0,1,0,0,1,1,1,0,0,1,1,1,1,1,0,0,0,1,0,0,0
  };
 
  bit q;
 
  for(int i=50; i<92; i=i+6)
    for(int j=230; j<410; j=j+6) begin
      q=queue.pop_front();
      draw_pixel(q,i,j);
    end
 
  // FAULT ON: red battery bar is added by battery_bar()
  for(int i=210;i<251;i++)
    for(int j=30;j<611;j++)
      fr[i][j]=8'h99;
 
endfunction
 
 
function void fault_in_2();
 
  bit queue[$] = '{
    1,1,1,1,1,0,0,1,1,1,0,0,1,0,0,0,1,0,1,0,0,0,0,0,1,1,1,1,1,0,
    1,0,0,0,0,0,1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,0,0,0,0,0,1,0,0,0,
    1,0,0,0,0,0,1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,0,0,0,0,0,1,0,0,0,
    1,1,1,1,0,0,1,1,1,1,1,0,1,0,0,0,1,0,1,0,0,0,0,0,0,0,1,0,0,0,
    1,0,0,0,0,0,1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,0,0,0,0,0,1,0,0,0,
    1,0,0,0,0,0,1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,0,0,0,0,0,1,0,0,0,
    1,0,0,0,0,0,1,0,0,0,1,0,0,1,1,1,0,0,1,1,1,1,1,0,0,0,1,0,0,0
  };
 
  bit q;
 
  for(int i=50; i<92; i=i+6)
    for(int j=230; j<410; j=j+6) begin
      q=queue.pop_front();
      draw_pixel(q,i,j);
    end
 
  // FAULT OFF: battery bar is added by battery_bar()
  for(int i=210;i<251;i++)
    for(int j=30;j<611;j++)
      fr[i][j]=8'h88;
 
endfunction
 
 
function void charging_in();
 
  bit queue[$] = '{
    0,1,1,1,0,0,1,0,0,0,1,0,0,1,1,1,0,0,1,1,1,1,0,0,0,1,1,1,0,0,1,1,1,1,1,0,1,0,0,0,1,0,0,1,1,1,0,0,
    1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,0,1,0,0,0,1,0,0,0,1,1,0,0,1,0,1,0,0,0,1,0,
    1,0,0,0,0,0,1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,0,0,0,0,0,1,0,0,0,1,0,1,0,1,0,1,0,0,0,0,0,
    1,0,0,0,0,0,1,1,1,1,1,0,1,1,1,1,1,0,1,1,1,1,0,0,1,0,1,1,1,0,0,0,1,0,0,0,1,0,1,0,1,0,1,0,1,1,1,0,
    1,0,0,0,0,0,1,0,0,0,1,0,1,0,0,0,1,0,1,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,1,0,1,0,1,0,0,0,1,0,
    1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,1,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,1,1,0,1,0,0,0,1,0,
    0,1,1,1,0,0,1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,0,1,0,0,1,1,1,0,0,1,1,1,1,1,0,1,0,0,0,1,0,0,1,1,1,0,0
  };
 
  bit q;
 
  for(int i=50; i<92; i=i+6)
    for(int j=176; j<464; j=j+6) begin
      q=queue.pop_front();
      draw_pixel(q,i,j);
    end
 
endfunction
 
 
function void complete_in_1();
 
  bit queue[$] = '{
    0,1,1,1,0,0,0,1,1,1,0,0,1,0,0,0,1,0,1,1,1,1,0,0,1,0,0,0,0,0,1,1,1,1,1,0,1,1,1,1,1,0,1,1,1,1,1,0,
    1,0,0,0,1,0,1,0,0,0,1,0,1,1,0,1,1,0,1,0,0,0,1,0,1,0,0,0,0,0,1,0,0,0,0,0,0,0,1,0,0,0,1,0,0,0,0,0,
    1,0,0,0,0,0,1,0,0,0,1,0,1,0,1,0,1,0,1,0,0,0,1,0,1,0,0,0,0,0,1,0,0,0,0,0,0,0,1,0,0,0,1,0,0,0,0,0,
    1,0,0,0,0,0,1,0,0,0,1,0,1,0,1,0,1,0,1,1,1,1,0,0,1,0,0,0,0,0,1,1,1,1,0,0,0,0,1,0,0,0,1,1,1,1,0,0,
    1,0,0,0,0,0,1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,0,0,0,1,0,0,0,0,0,1,0,0,0,0,0,0,0,1,0,0,0,1,0,0,0,0,0,
    1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,0,0,0,1,0,0,0,0,0,1,0,0,0,0,0,0,0,1,0,0,0,1,0,0,0,0,0,
    0,1,1,1,0,0,0,1,1,1,0,0,1,0,0,0,1,0,1,0,0,0,0,0,1,1,1,1,1,0,1,1,1,1,1,0,0,0,1,0,0,0,1,1,1,1,1,0
  };
 
  bit q;
 
  for(int i=50; i<92; i=i+6)
    for(int j=176; j<464; j=j+6) begin
      q=queue.pop_front();
      draw_pixel(q,i,j);
    end
  for(int i=210;i<251;i++)
    for(int j=30;j<611;j++)
      fr[i][j]=8'haa;
 
 
endfunction
 
 
function void complete_in_2();
 
  bit queue[$] = '{
    0,1,1,1,0,0,0,1,1,1,0,0,1,0,0,0,1,0,1,1,1,1,0,0,1,0,0,0,0,0,1,1,1,1,1,0,1,1,1,1,1,0,1,1,1,1,1,0,
    1,0,0,0,1,0,1,0,0,0,1,0,1,1,0,1,1,0,1,0,0,0,1,0,1,0,0,0,0,0,1,0,0,0,0,0,0,0,1,0,0,0,1,0,0,0,0,0,
    1,0,0,0,0,0,1,0,0,0,1,0,1,0,1,0,1,0,1,0,0,0,1,0,1,0,0,0,0,0,1,0,0,0,0,0,0,0,1,0,0,0,1,0,0,0,0,0,
    1,0,0,0,0,0,1,0,0,0,1,0,1,0,1,0,1,0,1,1,1,1,0,0,1,0,0,0,0,0,1,1,1,1,0,0,0,0,1,0,0,0,1,1,1,1,0,0,
    1,0,0,0,0,0,1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,0,0,0,1,0,0,0,0,0,1,0,0,0,0,0,0,0,1,0,0,0,1,0,0,0,0,0,
    1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,0,0,0,1,0,0,0,0,0,1,0,0,0,0,0,0,0,1,0,0,0,1,0,0,0,0,0,
    0,1,1,1,0,0,0,1,1,1,0,0,1,0,0,0,1,0,1,0,0,0,0,0,1,1,1,1,1,0,1,1,1,1,1,0,0,0,1,0,0,0,1,1,1,1,1,0
  };
 
  bit q;
 
  for(int i=50; i<92; i=i+6)
    for(int j=176; j<464; j=j+6) begin
      q=queue.pop_front();
      draw_pixel(q,i,j);
    end
  for(int i=210;i<251;i++)
    for(int j=30;j<611;j++)
      fr[i][j]=8'h88;
 
 
endfunction
 
 
function void precharge_in();
 
  bit queue[$] = '{
    1,1,1,1,0,0,1,1,1,1,0,0,1,1,1,1,1,0,0,1,1,1,0,0,1,0,0,0,1,0,0,1,1,1,0,0,1,1,1,1,0,0,0,1,1,1,0,0,1,1,1,1,1,0,
    1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,0,0,0,1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,0,0,0,
    1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,0,0,0,1,0,0,0,0,0,1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,0,0,0,1,0,0,0,0,0,
    1,1,1,1,0,0,1,1,1,1,0,0,1,1,1,1,0,0,1,0,0,0,0,0,1,1,1,1,1,0,1,1,1,1,1,0,1,1,1,1,0,0,1,0,1,1,1,0,1,1,1,1,0,0,
    1,0,0,0,0,0,1,0,1,0,0,0,1,0,0,0,0,0,1,0,0,0,0,0,1,0,0,0,1,0,1,0,0,0,1,0,1,0,1,0,0,0,1,0,0,0,1,0,1,0,0,0,0,0,
    1,0,0,0,0,0,1,0,0,1,0,0,1,0,0,0,0,0,1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,1,0,0,1,0,0,0,1,0,1,0,0,0,0,0,
    1,0,0,0,0,0,1,0,0,0,1,0,1,1,1,1,1,0,0,1,1,1,0,0,1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,0,1,0,0,1,1,1,0,0,1,1,1,1,1,0
  };
 
  bit q;
 
  for(int i=50; i<92; i=i+6)
    for(int j=158; j<482; j=j+6) begin
      q=queue.pop_front();
      draw_pixel(q,i,j);
    end
 
  // PRECHARGE indicator
  for(int i=150;i<181;i++)
    for(int j=520;j<561;j++)
      fr[i][j]=8'hFF;
 
endfunction
 
 
function void connected_in();
 
  bit queue[$] = '{
    0,1,1,1,0,0,0,1,1,1,0,0,1,0,0,0,1,0,1,0,0,0,1,0,1,1,1,1,1,0,0,1,1,1,0,0,1,1,1,1,1,0,1,1,1,1,1,0,1,1,1,1,0,0,
    1,0,0,0,1,0,1,0,0,0,1,0,1,1,0,0,1,0,1,1,0,0,1,0,1,0,0,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,0,0,1,0,0,0,1,0,
    1,0,0,0,0,0,1,0,0,0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,0,0,0,0,1,0,0,0,0,0,0,0,1,0,0,0,1,0,0,0,0,0,1,0,0,0,1,0,
    1,0,0,0,0,0,1,0,0,0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,1,1,1,1,0,0,1,0,0,0,0,0,0,0,1,0,0,0,1,1,1,1,0,0,1,0,0,0,1,0,
    1,0,0,0,0,0,1,0,0,0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,0,0,0,0,1,0,0,0,0,0,0,0,1,0,0,0,1,0,0,0,0,0,1,0,0,0,1,0,
    1,0,0,0,1,0,1,0,0,0,1,0,1,0,0,1,1,0,1,0,0,1,1,0,1,0,0,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,0,0,1,0,0,0,1,0,
    0,1,1,1,0,0,0,1,1,1,0,0,1,0,0,0,1,0,1,0,0,0,1,0,1,1,1,1,1,0,0,1,1,1,0,0,0,0,1,0,0,0,1,1,1,1,1,0,1,1,1,1,0,0
  };
 
  bit q;
 
  for(int i=50; i<92; i=i+6)
    for(int j=158; j<482; j=j+6) begin
      q=queue.pop_front();
      draw_pixel(q,i,j);
    end
 
  // CONNECTED indicator
  for(int i=150;i<181;i++)
    for(int j=200;j<241;j++)
      fr[i][j]=8'hFF;
 
endfunction
 
 
function void fill();
 
  // Initialize complete frame
  for(int i=0;i<525;i++)
    for(int j=0;j<800;j++)
      fr[i][j]=8'h88;
 
  // Visible area: Dark blue
  for(int i=0;i<480;i++)
    for(int j=0;j<640;j++)
      fr[i][j]=8'hBC;
 
  // Four indicator boxes
  for(int i=150;i<181;i++) begin
    for(int j=40;j<81;j++)
      fr[i][j]=8'h88;
 
    for(int j=200;j<241;j++)
      fr[i][j]=8'h88;
 
    for(int j=360;j<401;j++)
      fr[i][j]=8'h88;
 
    for(int j=520;j<561;j++)
      fr[i][j]=8'h88;
  end
 
  // Outer battery casing
  for(int i=200;i<261;i++)
    for(int j=20;j<621;j++)
      fr[i][j]=8'h88;
 
  // Battery terminal
  for(int i=215;i<246;i++)
    for(int j=621;j<631;j++)
      fr[i][j]=8'h88;
 
  // Inner battery bar
  for(int i=210;i<250;i++)
    for(int j=30;j<611;j++)
      fr[i][j]=8'h88;
 
endfunction
 
 
// COMMON CHARACTER PIXEL ASSIGNMENTS
// Use these inside each existing state function
 
function void draw_pixel(
  input bit q,
  input int i,
  input int j
);
 
  if(q) begin
    for(int k=i;k<i+6;k++)
      for(int l=j;l<j+6;l++)
        fr[k][l]=8'hFF;
  end
  else begin
    for(int k=i;k<i+6;k++)
      for(int l=j;l<j+6;l++)
        fr[k][l]=8'hBC;
  end
 
endfunction
 
 
// HSYNC AND VSYNC
 
function void add_sync();
 
  bit hsync;
  bit vsync;
 
  for(int i=0;i<525;i++) begin
 
    // VSYNC low: lines 490 and 491
    vsync = !((i>=490) && (i<492));
 
    for(int j=0;j<800;j++) begin
 
      // HSYNC low: pixels 656 to 751
      hsync = !((j>=656) && (j<752));
 
      fr[i][j][7] = hsync;
      fr[i][j][3] = vsync;
 
    end
  end
 
endfunction
 
endclass
