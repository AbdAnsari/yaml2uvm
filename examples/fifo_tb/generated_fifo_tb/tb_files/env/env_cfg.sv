//============================================================
// Config : env_cfg
//============================================================

class env_cfg extends uvm_object;

  `uvm_object_utils(env_cfg)

  wr_agent_cfg  wr_cfg;
  rd_agent_cfg  rd_cfg;

  function new(string name = "env_cfg");
    super.new(name);
    wr_cfg = wr_agent_cfg::type_id::create("wr_cfg");
    rd_cfg = rd_agent_cfg::type_id::create("rd_cfg");
  endfunction

endclass
