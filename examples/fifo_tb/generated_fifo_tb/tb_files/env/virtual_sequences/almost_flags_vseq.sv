class almost_flags_vseq extends base_vseq;
  `uvm_object_utils(almost_flags_vseq)
  function new(string name="almost_flags_vseq"); super.new(name); endfunction
  event all_done;
  task pre_body();
    uvm_config_db#(fifo_tb_chk_pkg::fifo_tb_chk_mode_e)::set(
        null,"uvm_test_top.env.scb","chk_mode",fifo_tb_chk_pkg::chk_almost_flags);
  endtask
  task body();
    if(starting_phase!=null) starting_phase.raise_objection(this);
    `uvm_info("VSEQ","Running almost_flags_vseq",UVM_LOW)
    if(p_sequencer==null)     `uvm_fatal(get_type_name(),"p_sequencer null")
    if(p_sequencer.wr_seqr==null) `uvm_fatal(get_type_name(),"wr_seqr null")
    if(p_sequencer.rd_seqr==null) `uvm_fatal(get_type_name(),"rd_seqr null")
    fork
      begin wr_burst_seq w=wr_burst_seq::type_id::create("w"); w.burst_len=15;
        w.start(p_sequencer.wr_seqr);
        rd_burst_seq rb=rd_burst_seq::type_id::create("rb"); rb.burst_len=14;
        rb.start(p_sequencer.rd_seqr);
        rd_smoke_seq r=rd_smoke_seq::type_id::create("r");
        r.start(p_sequencer.rd_seqr); ->all_done; end
      begin #5000ns; `uvm_warning("TIMEOUT","almost_flags timed out"); apply_rst(4); end
    join_any
    disable fork; @all_done;
    if(starting_phase!=null) starting_phase.drop_objection(this);
    `uvm_info(get_type_name(),"almost_flags_vseq done",UVM_LOW)
  endtask
endclass
