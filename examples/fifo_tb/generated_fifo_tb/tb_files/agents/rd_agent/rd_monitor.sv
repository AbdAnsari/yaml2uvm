class rd_monitor extends uvm_monitor;
  `uvm_component_utils(rd_monitor)
  virtual rd_if.MON_MP vif; rd_agent_cfg cfg;
  uvm_analysis_port #(rd_item) analysis_port;
  uvm_analysis_port #(rd_item) cov_port;
  function new(string name,uvm_component parent);
    super.new(name,parent);
    analysis_port=new("analysis_port",this); cov_port=new("cov_port",this);
  endfunction
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db#(rd_agent_cfg)::get(this,"","cfg",cfg)) `uvm_fatal("RD_MON","no cfg")
    vif=cfg.vif_mon;
  endfunction
  task run_phase(uvm_phase phase);
    rd_item item;
    forever begin
      @(vif.mon_cb);
      item=rd_item::type_id::create("item",this);
      item.rd_en=vif.mon_cb.rd_en; item.rd_data=vif.mon_cb.rd_data;
      item.empty=vif.mon_cb.empty; item.almost_empty=vif.mon_cb.almost_empty;
      item.fill_level=vif.mon_cb.fill_level;
      cov_port.write(item);
      if(vif.mon_cb.rd_en && !vif.mon_cb.empty) begin
        @(vif.mon_cb); item.rd_data=vif.mon_cb.rd_data;
        `uvm_info("RD_MON",$sformatf("Read: data=0x%02h fill=%0d",item.rd_data,item.fill_level),UVM_HIGH)
        analysis_port.write(item);
      end
    end
  endtask
endclass
