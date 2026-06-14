class rd_empty_guard_seq extends rd_base_seq;
  `uvm_object_utils(rd_empty_guard_seq)
  function new(string name="rd_empty_guard_seq"); super.new(name); endfunction
  virtual task body();
    rd_item item; repeat(20) begin
      item=rd_item::type_id::create("item");
      start_item(item); assert(item.randomize()) else `uvm_error(get_type_name(),"rand failed")
      finish_item(item); end
    `uvm_info(get_type_name(),"Empty guard done",UVM_LOW)
  endtask
endclass
