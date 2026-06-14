class wr_base_seq extends uvm_sequence #(wr_item);
  `uvm_object_utils(wr_base_seq)
  function new(string name="wr_base_seq"); super.new(name); endfunction
  virtual task body(); `uvm_info(get_type_name(),"WR base seq",UVM_LOW) endtask
endclass
