interface rd_if(input logic clk,input logic rst_n);
  logic rd_en; logic [7:0] rd_data; logic empty; logic almost_empty; logic [4:0] fill_level;
  clocking drv_cb @(posedge clk); output rd_en; input rd_data,empty,almost_empty,fill_level; endclocking
  clocking mon_cb @(posedge clk); input rd_en,rd_data,empty,almost_empty,fill_level; endclocking
  modport DRV_MP(clocking drv_cb,input rst_n,input clk);
  modport MON_MP(clocking mon_cb,input rst_n,input clk);
endinterface
