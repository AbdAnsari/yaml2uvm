class simultaneous_wr_rd_vseq extends base_vseq;
  `uvm_object_utils(simultaneous_wr_rd_vseq)
  function new(string name="simultaneous_wr_rd_vseq"); super.new(name); endfunction
  event all_done;
  task pre_body();
    uvm_config_db#(fifo_tb_chk_pkg::fifo_tb_chk_mode_e)::set(
        null,"uvm_test_top.env.scb","chk_mode",fifo_tb_chk_pkg::chk_simultaneous_wr_rd);
  endtask
  task body();
    if(starting_phase!=null) starting_phase.raise_objection(this);
    `uvm_info("VSEQ","Running simultaneous_wr_rd_vseq",UVM_LOW)
    if(p_sequencer==null)     `uvm_fatal(get_type_name(),"p_sequencer null")
    if(p_sequencer.wr_seqr==null) `uvm_fatal(get_type_name(),"wr_seqr null")
    if(p_sequencer.rd_seqr==null) `uvm_fatal(get_type_name(),"rd_seqr null")
    fork
      begin wr_rand_data_seq w=wr_rand_data_seq::type_id::create("w");
        rd_rand_rd_seq r=rd_rand_rd_seq::type_id::create("r");
        fork w.start(p_sequencer.wr_seqr); r.start(p_sequencer.rd_seqr); join ->all_done; end
      begin #5000ns; `uvm_warning("TIMEOUT","simultaneous_wr_rd timed out"); apply_rst(4); end
    join_any
    disable fork; @all_done;
    if(starting_phase!=null) starting_phase.drop_objection(this);
    `uvm_info(get_type_name(),"simultaneous_wr_rd_vseq done",UVM_LOW)
  endtask
endclass
