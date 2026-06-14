class rd_burst_seq extends rd_base_seq;
  `uvm_object_utils(rd_burst_seq)
  int unsigned burst_len=8;
  function new(string name="rd_burst_seq"); super.new(name); endfunction
  virtual task body();
    rd_item item; repeat(burst_len) begin
      item=rd_item::type_id::create("item");
      start_item(item); assert(item.randomize()) else `uvm_error(get_type_name(),"rand failed")
      finish_item(item); end
    `uvm_info(get_type_name(),$sformatf("Burst %0d reads done",burst_len),UVM_LOW)
  endtask
endclass
