class wr_overflow_guard_seq extends wr_base_seq;
  `uvm_object_utils(wr_overflow_guard_seq)
  function new(string name="wr_overflow_guard_seq"); super.new(name); endfunction
  virtual task body();
    wr_item item; repeat(20) begin
      item=wr_item::type_id::create("item");
      start_item(item); assert(item.randomize()) else `uvm_error(get_type_name(),"rand failed")
      finish_item(item); end
    `uvm_info(get_type_name(),"Overflow guard done",UVM_LOW)
  endtask
endclass
