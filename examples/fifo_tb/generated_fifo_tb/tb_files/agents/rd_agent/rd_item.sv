class rd_item extends uvm_sequence_item;
  `uvm_object_utils(rd_item)
  rand logic rd_en;
  logic [7:0] rd_data; logic empty; logic almost_empty; logic [4:0] fill_level;
  constraint rd_en_default_c { rd_en==1'b1; }
  `uvm_object_utils_begin(rd_item)
    `uvm_field_int(rd_en,UVM_ALL_ON) `uvm_field_int(rd_data,UVM_ALL_ON)
    `uvm_field_int(empty,UVM_ALL_ON) `uvm_field_int(almost_empty,UVM_ALL_ON)
    `uvm_field_int(fill_level,UVM_ALL_ON)
  `uvm_object_utils_end
  function new(string name="rd_item"); super.new(name); endfunction
endclass
