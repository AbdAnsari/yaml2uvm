//============================================================
// Virtual Sequencer : virtual_sequencer
//============================================================

class virtual_sequencer extends uvm_sequencer;

  `uvm_component_utils(virtual_sequencer)

  wr_sequencer  wr_seqr;
  rd_sequencer  rd_seqr;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

endclass
