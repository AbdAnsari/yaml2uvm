class rd_rand_rd_seq extends rd_base_seq;
  `uvm_object_utils(rd_rand_rd_seq)
  function new(string name="rd_rand_rd_seq"); super.new(name); endfunction
  virtual task body();
    rd_item item; repeat(32) begin
      item=rd_item::type_id::create("item");
      start_item(item); assert(item.randomize()) else `uvm_error(get_type_name(),"rand failed")
      finish_item(item); end
  endtask
endclass
