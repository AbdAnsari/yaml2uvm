class rd_base_seq extends uvm_sequence #(rd_item);
  `uvm_object_utils(rd_base_seq)
  function new(string name="rd_base_seq"); super.new(name); endfunction
  virtual task body(); `uvm_info(get_type_name(),"RD base seq",UVM_LOW) endtask
endclass
