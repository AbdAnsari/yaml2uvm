package wr_agent_pkg;
  import uvm_pkg::*; `include "uvm_macros.svh"
  `include "wr_item.sv" `include "wr_agent_cfg.sv" `include "wr_sequencer.sv"
  `include "wr_driver.sv" `include "wr_monitor.sv" `include "wr_agent_cov.sv" `include "wr_agent.sv"
  `include "wr_sequences/wr_base_seq.sv"
  `include "wr_sequences/wr_smoke_seq.sv"
  `include "wr_sequences/wr_burst_seq.sv"
  `include "wr_sequences/wr_full_fifo_seq.sv"
  `include "wr_sequences/wr_overflow_guard_seq.sv"
  `include "wr_sequences/wr_incr_data_seq.sv"
  `include "wr_sequences/wr_rand_data_seq.sv"
endpackage
