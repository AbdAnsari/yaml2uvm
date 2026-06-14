class wr_incr_data_seq extends wr_base_seq;
  `uvm_object_utils(wr_incr_data_seq)
  function new(string name="wr_incr_data_seq"); super.new(name); endfunction
  virtual task body();
    wr_item item; for(int i=0;i<16;i++) begin
      item=wr_item::type_id::create("item");
      start_item(item);
      assert(item.randomize() with {wr_data==i[7:0];}) else `uvm_error(get_type_name(),"rand failed")
      finish_item(item); end
    `uvm_info(get_type_name(),"Incr 0x00..0x0F done",UVM_LOW)
  endtask
endclass
