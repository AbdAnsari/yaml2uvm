module tb_top;
  `include "uvm_macros.svh"
  import uvm_pkg::*;

  clk_rst_if clk_rst_if_inst();
  wr_if wr_if_inst(.clk(clk_rst_if_inst.clk),.rst_n(clk_rst_if_inst.rst_n));
  rd_if rd_if_inst(.clk(clk_rst_if_inst.clk),.rst_n(clk_rst_if_inst.rst_n));

  sync_fifo #(.DATA_WIDTH(8),.DEPTH(16)) dut(
    .clk(clk_rst_if_inst.clk), .rst_n(clk_rst_if_inst.rst_n),
    .wr_en(wr_if_inst.wr_en), .wr_data(wr_if_inst.wr_data),
    .full(wr_if_inst.full), .almost_full(wr_if_inst.almost_full),
    .rd_en(rd_if_inst.rd_en), .rd_data(rd_if_inst.rd_data),
    .empty(rd_if_inst.empty), .almost_empty(rd_if_inst.almost_empty),
    .fill_level(wr_if_inst.fill_level)
  );
  assign rd_if_inst.fill_level = wr_if_inst.fill_level;

  initial begin
    uvm_config_db#(virtual clk_rst_if)::set(null,"uvm_test_top*","clk_rst_vif",clk_rst_if_inst);
    uvm_config_db#(virtual wr_if.DRV_MP)::set(null,"uvm_test_top*","wr_vif",wr_if_inst.DRV_MP);
    uvm_config_db#(virtual wr_if.MON_MP)::set(null,"uvm_test_top*","wr_vif",wr_if_inst.MON_MP);
    uvm_config_db#(virtual rd_if.DRV_MP)::set(null,"uvm_test_top*","rd_vif",rd_if_inst.DRV_MP);
    uvm_config_db#(virtual rd_if.MON_MP)::set(null,"uvm_test_top*","rd_vif",rd_if_inst.MON_MP);
    run_test();
  end

  initial begin
    string fsdb_name;
    if($value$plusargs("FSDB_NAME=%s",fsdb_name)) $fsdbDumpfile(fsdb_name);
    else $fsdbDumpfile("fifo_tb.fsdb");
    $fsdbDumpvars(0,tb_top); $fsdbDumpMDA;
  end
endmodule
