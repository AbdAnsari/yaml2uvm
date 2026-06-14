class wr_agent_cov extends uvm_subscriber #(wr_item);
  `uvm_component_utils(wr_agent_cov)
  covergroup wr_cg with function sample(wr_item t);
    option.per_instance=1;
    wr_data_cp: coverpoint t.wr_data {
      bins low={[8'h00:8'h3F]}; bins mid={[8'h40:8'hBF]};
      bins high={[8'hC0:8'hFF]}; bins zero={8'h00}; bins max={8'hFF}; }
    fill_at_wr_cp: coverpoint t.fill_level {
      bins empty={0}; bins quarter={[1:4]}; bins half={[5:8]};
      bins three_qtr={[9:14]}; bins full_minus1={15}; }
    full_cp:        coverpoint t.full        {bins lo={0}; bins hi={1};}
    almost_full_cp: coverpoint t.almost_full {bins lo={0}; bins hi={1};}
    data_x_fill: cross wr_data_cp,fill_at_wr_cp;
  endgroup
  function new(string name,uvm_component parent); super.new(name,parent); wr_cg=new(); endfunction
  virtual function void write(wr_item t); wr_cg.sample(t); endfunction
  function void report_phase(uvm_phase phase);
    super.report_phase(phase);
    `uvm_info("COV_REPORT",$sformatf("WR Coverage: %0.2f%%",wr_cg.get_inst_coverage()),UVM_LOW)
  endfunction
endclass
