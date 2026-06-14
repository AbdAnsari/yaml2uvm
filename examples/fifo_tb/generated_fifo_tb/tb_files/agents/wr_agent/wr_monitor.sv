class wr_monitor extends uvm_monitor;
  `uvm_component_utils(wr_monitor)
  virtual wr_if.MON_MP vif; wr_agent_cfg cfg;
  uvm_analysis_port #(wr_item) analysis_port;
  uvm_analysis_port #(wr_item) cov_port;
  function new(string name,uvm_component parent);
    super.new(name,parent);
    analysis_port=new("analysis_port",this); cov_port=new("cov_port",this);
  endfunction
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db#(wr_agent_cfg)::get(this,"","cfg",cfg)) `uvm_fatal("WR_MON","no cfg")
    vif=cfg.vif_mon;
  endfunction
  task run_phase(uvm_phase phase);
    wr_item item;
    forever begin
      @(vif.mon_cb);
      item=wr_item::type_id::create("item",this);
      item.wr_en=vif.mon_cb.wr_en; item.wr_data=vif.mon_cb.wr_data;
      item.full=vif.mon_cb.full; item.almost_full=vif.mon_cb.almost_full;
      item.fill_level=vif.mon_cb.fill_level;
      cov_port.write(item);
      if(vif.mon_cb.wr_en && !vif.mon_cb.full) begin
        `uvm_info("WR_MON",$sformatf("Write: data=0x%02h fill=%0d",item.wr_data,item.fill_level),UVM_HIGH)
        analysis_port.write(item);
      end
    end
  endtask
endclass
