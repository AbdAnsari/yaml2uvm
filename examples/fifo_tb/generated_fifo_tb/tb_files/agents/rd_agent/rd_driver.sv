class rd_driver extends uvm_driver #(rd_item);
  `uvm_component_utils(rd_driver)
  virtual rd_if.DRV_MP vif; rd_agent_cfg cfg; rd_item item;
  function new(string name,uvm_component parent); super.new(name,parent); endfunction
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db#(rd_agent_cfg)::get(this,"","cfg",cfg)) `uvm_fatal("RD_DRV","no cfg")
    if(cfg.vif_drv==null) `uvm_fatal("RD_DRV","vif_drv NULL") vif=cfg.vif_drv;
  endfunction
  task run_phase(uvm_phase phase);
    `uvm_info("RD_DRV","Driver started",UVM_LOW)
    vif.drv_cb.rd_en<=0; wait(vif.rst_n); @(vif.drv_cb);
    forever begin
      seq_item_port.get_next_item(item); drive_transfer(item); seq_item_port.item_done();
    end
  endtask
  task drive_transfer(rd_item item);
    while(vif.drv_cb.empty) begin `uvm_info("RD_DRV","FIFO empty-wait",UVM_HIGH) @(vif.drv_cb); end
    vif.drv_cb.rd_en<=item.rd_en; @(vif.drv_cb); vif.drv_cb.rd_en<=0;
    `uvm_info("RD_DRV",$sformatf("Read issued fill=%0d data=0x%02h",vif.drv_cb.fill_level,vif.drv_cb.rd_data),UVM_HIGH)
  endtask
endclass
