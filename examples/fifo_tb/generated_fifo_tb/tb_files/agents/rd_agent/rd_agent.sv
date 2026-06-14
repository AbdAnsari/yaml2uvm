//============================================================
// Agent : rd_agent
//============================================================

class rd_agent extends uvm_agent;

  `uvm_component_utils(rd_agent)

  rd_driver                   driver;
  rd_monitor                  monitor;
  rd_sequencer #(rd_item) sequencer;
  rd_agent_cfg                cfg;
  rd_agent_cov                cov;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  // ---------------------------------------------------------
  // Build Phase
  // ---------------------------------------------------------
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(rd_agent_cfg)::get(this, "", "cfg", cfg))
      `uvm_fatal("RD_AGENT", "Cannot get rd_agent_cfg")

    monitor = rd_monitor::type_id::create("monitor", this);
    cov     = rd_agent_cov::type_id::create("cov", this);

    if (cfg.is_active == UVM_ACTIVE) begin
      driver    = rd_driver::type_id::create("driver", this);
      sequencer = rd_sequencer::type_id::create("sequencer", this);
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
