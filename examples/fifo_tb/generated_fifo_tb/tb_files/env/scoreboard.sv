class scoreboard extends uvm_component;
  `uvm_component_utils(scoreboard)
  uvm_tlm_analysis_fifo #(wr_item) wr_fifo;
  uvm_tlm_analysis_fifo #(rd_item) rd_fifo;
  fifo_tb_chk_pkg::fifo_tb_chk_mode_e chk_mode;
  logic [7:0] ref_q[$];
  int unsigned checks_passed,checks_failed,overflow_events,underflow_events;
  function new(string name,uvm_component parent); super.new(name,parent); endfunction
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    wr_fifo=new("wr_fifo",this); rd_fifo=new("rd_fifo",this);
    checks_passed=0; checks_failed=0; overflow_events=0; underflow_events=0;
  endfunction
  task run_phase(uvm_phase phase);
    `uvm_info("SCB","Scoreboard waiting for chk_mode...",UVM_LOW)
    uvm_config_db#(fifo_tb_chk_pkg::fifo_tb_chk_mode_e)::wait_modified(this,"","chk_mode");
    fork process_wr_fifo(); process_rd_fifo(); join
  endtask
  task process_wr_fifo();
    wr_item w;
    forever begin
      wr_fifo.get(w);
      if(!uvm_config_db#(fifo_tb_chk_pkg::fifo_tb_chk_mode_e)::get(this,"","chk_mode",chk_mode))
        chk_mode=fifo_tb_chk_pkg::chk_none;
      if(w.full && w.wr_en) begin
        overflow_events++;
        if(chk_mode!=fifo_tb_chk_pkg::chk_overflow_test)
          `uvm_error("SCB_OVERFLOW","Write-while-full! Driver backpressure failed.")
        continue;
      end
      ref_q.push_back(w.wr_data);
      `uvm_info("SCB_WR",$sformatf("REF push 0x%02h  q=%0d",w.wr_data,ref_q.size()),UVM_HIGH)
    end
  endtask
  task process_rd_fifo();
    rd_item r; logic [7:0] exp_data;
    forever begin
      rd_fifo.get(r);
      if(!uvm_config_db#(fifo_tb_chk_pkg::fifo_tb_chk_mode_e)::get(this,"","chk_mode",chk_mode))
        chk_mode=fifo_tb_chk_pkg::chk_none;
      if(ref_q.size()==0) begin
        underflow_events++;
        if(chk_mode!=fifo_tb_chk_pkg::chk_underflow_test)
          `uvm_error("SCB_UNDERFLOW","Read-while-empty! Driver backpressure failed.")
        continue;
      end
      exp_data=ref_q.pop_front();
      if(r.rd_data===exp_data) begin
        checks_passed++;
        `uvm_info("SCB_PASS",$sformatf("PASS EXP=0x%02h ACT=0x%02h q=%0d",exp_data,r.rd_data,ref_q.size()),UVM_HIGH)
      end else begin
        checks_failed++;
        `uvm_error("SCB_MISMATCH",$sformatf("FAIL EXP=0x%02h ACT=0x%02h",exp_data,r.rd_data))
      end
    end
  endtask
  function void report_phase(uvm_phase phase);
    super.report_phase(phase);
    `uvm_info("SCB_SUMMARY",$sformatf(
      "\n===== SCOREBOARD SUMMARY =====\n  PASS: %0d  FAIL: %0d  OVF: %0d  UNF: %0d  Residual: %0d\n==============================",
      checks_passed,checks_failed,overflow_events,underflow_events,ref_q.size()),UVM_LOW)
    if(checks_failed>0||ref_q.size()>0) `uvm_error("SCB_FINAL","TEST FAILED")
    else if(checks_passed==0) `uvm_warning("SCB_FINAL","No checks ran")
    else `uvm_info("SCB_FINAL","TEST PASSED",UVM_LOW)
  endfunction
endclass
