//============================================================
// Configuration : wr_agent_cfg
//============================================================

class wr_agent_cfg extends uvm_object;

  `uvm_object_utils(wr_agent_cfg)

  uvm_active_passive_enum is_active = UVM_ACTIVE;

  virtual wr_if.DRV_MP vif_drv;
  virtual wr_if.MON_MP vif_mon;

  function new(string name = "wr_agent_cfg");
    super.new(name);
  endfunction

endclass
