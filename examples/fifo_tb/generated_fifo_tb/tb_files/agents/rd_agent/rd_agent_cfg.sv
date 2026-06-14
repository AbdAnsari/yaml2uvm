//============================================================
// Configuration : rd_agent_cfg
//============================================================

class rd_agent_cfg extends uvm_object;

  `uvm_object_utils(rd_agent_cfg)

  uvm_active_passive_enum is_active = UVM_ACTIVE;

  virtual rd_if.DRV_MP vif_drv;
  virtual rd_if.MON_MP vif_mon;

  function new(string name = "rd_agent_cfg");
    super.new(name);
  endfunction

endclass
