class wr_driver extends uvm_driver #(wr_item);
  `uvm_component_utils(wr_driver)
  virtual wr_if.DRV_MP vif; wr_agent_cfg cfg; wr_item item;
  function new(string name,uvm_component parent); super.new(name,parent); endfunction
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db#(wr_agent_cfg)::get(this,"","cfg",cfg)) `uvm_fatal("WR_DRV","no cfg")
    if(cfg.vif_drv==null) `uvm_fatal("WR_DRV","vif_drv NULL") vif=cfg.vif_drv;
  endfunction
  task run_phase(uvm_phase phase);
    `uvm_info("WR_DRV","Driver started",UVM_LOW)
    vif.drv_cb.wr_en<=0; vif.drv_cb.wr_data<=0; wait(vif.rst_n); @(vif.drv_cb);
    forever begin
      seq_item_port.get_next_item(item); drive_transfer(item); seq_item_port.item_done();
    end
  endtask
  task drive_transfer(wr_item item);
    while(vif.drv_cb.full) begin `uvm_info("WR_DRV","FIFO full-wait",UVM_HIGH) @(vif.drv_cb); end
    vif.drv_cb.wr_en<=item.wr_en; vif.drv_cb.wr_data<=item.wr_data; @(vif.drv_cb);
    vif.drv_cb.wr_en<=0; vif.drv_cb.wr_data<=0;
    `uvm_info("WR_DRV",$sformatf("Wrote 0x%02h fill=%0d",item.wr_data,vif.drv_cb.fill_level),UVM_HIGH)
  endtask
endclass
