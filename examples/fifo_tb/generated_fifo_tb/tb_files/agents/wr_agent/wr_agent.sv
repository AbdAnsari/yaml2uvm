//============================================================
// Agent : wr_agent
//============================================================

class wr_agent extends uvm_agent;

  `uvm_component_utils(wr_agent)

  wr_driver                   driver;
  wr_monitor                  monitor;
  wr_sequencer #(wr_item) sequencer;
  wr_agent_cfg                cfg;
  wr_agent_cov                cov;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  // ---------------------------------------------------------
  // Build Phase
  // ---------------------------------------------------------
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(wr_agent_cfg)::get(this, "", "cfg", cfg))
      `uvm_fatal("WR_AGENT", "Cannot get wr_agent_cfg")

    monitor = wr_monitor::type_id::create("monitor", this);
    cov     = wr_agent_cov::type_id::create("cov", this);

    if (cfg.is_active == UVM_ACTIVE) begin
      driver    = wr_driver::type_id::create("driver", this);
      sequencer = wr_sequencer::type_id::create("sequencer", this);
    end
  endfunction

  // ---------------------------------------------------------
  // Connect Phase
  // ---------------------------------------------------------
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    if (cfg.is_active == UVM_ACTIVE)
      driver.seq_item_port.connect(sequencer.seq_item_export);
    monitor.cov_port.connect(cov.analysis_export);
  endfunction

endclass
