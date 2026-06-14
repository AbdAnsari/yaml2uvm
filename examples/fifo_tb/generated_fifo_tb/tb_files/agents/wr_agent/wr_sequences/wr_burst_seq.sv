class wr_burst_seq extends wr_base_seq;
  `uvm_object_utils(wr_burst_seq)
  int unsigned burst_len=8;
  function new(string name="wr_burst_seq"); super.new(name); endfunction
  virtual task body();
    wr_item item; repeat(burst_len) begin
      item=wr_item::type_id::create("item");
      start_item(item); assert(item.randomize()) else `uvm_error(get_type_name(),"rand failed")
      finish_item(item); end
    `uvm_info(get_type_name(),$sformatf("Burst %0d writes done",burst_len),UVM_LOW)
  endtask
endclass
