class fill_and_drain_vseq extends base_vseq;
  `uvm_object_utils(fill_and_drain_vseq)
  function new(string name="fill_and_drain_vseq"); super.new(name); endfunction
  event all_done;
  task pre_body();
    uvm_config_db#(fifo_tb_chk_pkg::fifo_tb_chk_mode_e)::set(
        null,"uvm_test_top.env.scb","chk_mode",fifo_tb_chk_pkg::chk_fill_and_drain);
  endtask
  task body();
    if(starting_phase!=null) starting_phase.raise_objection(this);
    `uvm_info("VSEQ","Running fill_and_drain_vseq",UVM_LOW)
    if(p_sequencer==null)     `uvm_fatal(get_type_name(),"p_sequencer null")
    if(p_sequencer.wr_seqr==null) `uvm_fatal(get_type_name(),"wr_seqr null")
    if(p_sequencer.rd_seqr==null) `uvm_fatal(get_type_name(),"rd_seqr null")
    fork
      begin wr_incr_data_seq w=wr_incr_data_seq::type_id::create("w");
        rd_drain_all_seq r=rd_drain_all_seq::type_id::create("r");
        w.start(p_sequencer.wr_seqr); r.start(p_sequencer.rd_seqr); ->all_done; end
      begin #5000ns; `uvm_warning("TIMEOUT","fill_and_drain timed out"); apply_rst(4); end
    join_any
    disable fork; @all_done;
    if(starting_phase!=null) starting_phase.drop_objection(this);
    `uvm_info(get_type_name(),"fill_and_drain_vseq done",UVM_LOW)
  endtask
endclass
