interface wr_if(input logic clk,input logic rst_n);
  logic wr_en; logic [7:0] wr_data; logic full; logic almost_full; logic [4:0] fill_level;
  clocking drv_cb @(posedge clk); output wr_en,wr_data; input full,almost_full,fill_level; endclocking
  clocking mon_cb @(posedge clk); input wr_en,wr_data,full,almost_full,fill_level; endclocking
  modport DRV_MP(clocking drv_cb,input rst_n,input clk);
  modport MON_MP(clocking mon_cb,input rst_n,input clk);
endinterface
