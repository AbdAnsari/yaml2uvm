class wr_item extends uvm_sequence_item;
  `uvm_object_utils(wr_item)
  rand logic [7:0] wr_data;
  rand logic       wr_en;
  logic full; logic almost_full; logic [4:0] fill_level;
  constraint wr_en_default_c { wr_en == 1'b1; }
  constraint wr_data_range_c { wr_data inside {[8'h00:8'hFF]}; }
  `uvm_object_utils_begin(wr_item)
    `uvm_field_int(wr_data,UVM_ALL_ON) `uvm_field_int(wr_en,UVM_ALL_ON)
    `uvm_field_int(full,UVM_ALL_ON) `uvm_field_int(almost_full,UVM_ALL_ON)
    `uvm_field_int(fill_level,UVM_ALL_ON)
  `uvm_object_utils_end
  function new(string name="wr_item"); super.new(name); endfunction
endclass
