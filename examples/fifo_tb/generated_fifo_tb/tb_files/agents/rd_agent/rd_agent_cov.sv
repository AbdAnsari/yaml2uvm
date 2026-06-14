class rd_agent_cov extends uvm_subscriber #(rd_item);
  `uvm_component_utils(rd_agent_cov)
  covergroup rd_cg with function sample(rd_item t);
    option.per_instance=1;
    rd_data_cp: coverpoint t.rd_data {
      bins low={[8'h00:8'h3F]}; bins mid={[8'h40:8'hBF]};
      bins high={[8'hC0:8'hFF]}; bins zero={8'h00}; bins max={8'hFF}; }
    fill_at_rd_cp: coverpoint t.fill_level {
      bins one={1}; bins quarter={[2:4]}; bins half={[5:8]};
      bins three_qtr={[9:15]}; bins full_val={16}; }
    empty_cp:        coverpoint t.empty        {bins lo={0}; bins hi={1};}
    almost_empty_cp: coverpoint t.almost_empty {bins lo={0}; bins hi={1};}
    data_x_fill: cross rd_data_cp,fill_at_rd_cp;
  endgroup
  function new(string name,uvm_component parent); super.new(name,parent); rd_cg=new(); endfunction
  virtual function void write(rd_item t); rd_cg.sample(t); endfunction
  function void report_phase(uvm_phase phase);
    super.report_phase(phase);
    `uvm_info("COV_REPORT",$sformatf("RD Coverage: %0.2f%%",rd_cg.get_inst_coverage()),UVM_LOW)
  endfunction
endclass
