//============================================================
// Environment : env
//============================================================

class env extends uvm_env;

  `uvm_component_utils(env)

  // Agents
  wr_agent  wr_ag;
  rd_agent  rd_ag;

  // Scoreboard + Virtual Sequencer
  scoreboard        scb;
  virtual_sequencer vseqr;

  // Config
  env_cfg cfg;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  // ---------------------------------------------------------
  // Build Phase
  // ---------------------------------------------------------
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    if (!uvm_config_db#(env_cfg)::get(this, "", "cfg", cfg))
      `uvm_fatal("ENV", "Cannot get env_cfg")

    // Pass agent configs
    uvm_config_db#(wr_agent_cfg)::set(this, "wr_ag*", "cfg", cfg.wr_cfg);
    uvm_config_db#(rd_agent_cfg)::set(this, "rd_ag*", "cfg", cfg.rd_cfg);

    // Create agents
    wr_ag = wr_agent::type_id::create("wr_ag", this);
    rd_ag = rd_agent::type_id::create("rd_ag", this);

    scb   = scoreboard::type_id::create("scb",   this);
    vseqr = virtual_sequencer::type_id::create("vseqr", this);
  endfunction

  // ---------------------------------------------------------
  // Connect Phase
  // ---------------------------------------------------------
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    // Connect monitor analysis ports → scoreboard FIFOs
    wr_ag.monitor.analysis_port.connect(scb.wr_fifo.analysis_export);
    rd_ag.monitor.analysis_port.connect(scb.rd_fifo.analysis_export);

    // Connect sequencers → virtual sequencer
    if (cfg.wr_cfg.is_active == UVM_ACTIVE)
      vseqr.wr_seqr = wr_ag.sequencer;
    if (cfg.rd_cfg.is_active == UVM_ACTIVE)
      vseqr.rd_seqr = rd_ag.sequencer;
  endfunction

endclass
