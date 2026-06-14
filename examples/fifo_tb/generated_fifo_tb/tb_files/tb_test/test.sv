class test extends uvm_test;
  `uvm_component_utils(test)
  env env; test_cfg m_cfg; string vseq_name;
  function new(string name="test",uvm_component parent); super.new(name,parent); endfunction
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if($value$plusargs("VSEQ=%s",vseq_name)) begin
      `uvm_info("TEST",$sformatf("Override: base_vseq -> %s",vseq_name),UVM_LOW)
      uvm_factory::get().set_type_override_by_name("base_vseq",vseq_name);
    end
    m_cfg=test_cfg::type_id::create("m_cfg");
    m_cfg.m_env_cfg.wr_cfg.is_active=UVM_ACTIVE;
    m_cfg.m_env_cfg.rd_cfg.is_active=UVM_ACTIVE;
    if(!uvm_config_db#(virtual wr_if.DRV_MP)::get(this,"","wr_vif",m_cfg.m_env_cfg.wr_cfg.vif_drv))
      `uvm_fatal("TEST","no wr_if DRV_MP")
    if(!uvm_config_db#(virtual wr_if.MON_MP)::get(this,"","wr_vif",m_cfg.m_env_cfg.wr_cfg.vif_mon))
      `uvm_fatal("TEST","no wr_if MON_MP")
    if(!uvm_config_db#(virtual rd_if.DRV_MP)::get(this,"","rd_vif",m_cfg.m_env_cfg.rd_cfg.vif_drv))
      `uvm_fatal("TEST","no rd_if DRV_MP")
    if(!uvm_config_db#(virtual rd_if.MON_MP)::get(this,"","rd_vif",m_cfg.m_env_cfg.rd_cfg.vif_mon))
      `uvm_fatal("TEST","no rd_if MON_MP")
    uvm_config_db#(env_cfg)::set(this,"env","cfg",m_cfg.m_env_cfg);
    env=env_pkg::env::type_id::create("env",this);
  endfunction
  task run_phase(uvm_phase phase);
    base_vseq vseq;
    phase.raise_objection(this);
    vseq=base_vseq::type_id::create("vseq");
    if(vseq==null) `uvm_fatal("TEST","Failed to create vseq")
    `uvm_info("TEST",$sformatf("Starting: %s",vseq.get_type_name()),UVM_LOW)
    vseq.start(env.vseqr);
    #100ns; phase.drop_objection(this);
  endtask
endclass
