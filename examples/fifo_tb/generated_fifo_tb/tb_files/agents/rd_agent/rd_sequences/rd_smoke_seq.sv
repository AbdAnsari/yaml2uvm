class rd_smoke_seq extends rd_base_seq;
  `uvm_object_utils(rd_smoke_seq)
  function new(string name="rd_smoke_seq"); super.new(name); endfunction
  virtual task body();
    rd_item item=rd_item::type_id::create("item");
    start_item(item); assert(item.randomize()) else `uvm_error(get_type_name(),"rand failed")
    finish_item(item);
  endtask
endclass
