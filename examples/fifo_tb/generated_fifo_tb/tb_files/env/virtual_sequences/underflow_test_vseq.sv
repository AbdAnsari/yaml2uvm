class underflow_test_vseq extends base_vseq;
  `uvm_object_utils(underflow_test_vseq)
  function new(string name="underflow_test_vseq"); super.new(name); endfunction
  event all_done;
  task pre_body();
    uvm_config_db#(fifo_tb_chk_pkg::fifo_tb_chk_mode_e)::set(
        null,"uvm_test_top.env.scb","chk_mode",fifo_tb_chk_pkg::chk_underflow_test);
  endtask
  task body();
    if(starting_phase!=null) starting_phase.raise_objection(this);
    `uvm_info("VSEQ","Running underflow_test_vseq",UVM_LOW)
    if(p_sequencer==null)     `uvm_fatal(get_type_name(),"p_sequencer null")
    if(p_sequencer.wr_seqr==null) `uvm_fatal(get_type_name(),"wr_seqr null")
    if(p_sequencer.rd_seqr==null) `uvm_fatal(get_type_name(),"rd_seqr null")
    fork
      begin rd_empty_guard_seq r=rd_empty_guard_seq::type_id::create("r");
        r.start(p_sequencer.rd_seqr);
        wr_burst_seq w=wr_burst_seq::type_id::create("w"); w.burst_len=4;
        w.start(p_sequencer.wr_seqr);
        rd_empty_guard_seq r2=rd_empty_guard_seq::type_id::create("r2");
        r2.start(p_sequencer.rd_seqr); ->all_done; end
      begin #5000ns; `uvm_warning("TIMEOUT","underflow_test timed out"); apply_rst(4); end
    join_any
    disable fork; @all_done;
    if(starting_phase!=null) starting_phase.drop_objection(this);
    `uvm_info(get_type_name(),"underflow_test_vseq done",UVM_LOW)
  endtask
endclass
