class base_vseq extends uvm_sequence;
  `uvm_object_utils(base_vseq)
  `uvm_declare_p_sequencer(virtual_sequencer)
  virtual clk_rst_if clk_rst_vif;
  function new(string name="base_vseq"); super.new(name); endfunction
  task get_clk_rst_vif();
    if(clk_rst_vif==null)
      if(!uvm_config_db#(virtual clk_rst_if)::get(null,"uvm_test_top.env","clk_rst_vif",clk_rst_vif))
        `uvm_fatal(get_type_name(),"clk_rst_vif not found")
  endtask
  task apply_rst(int unsigned cycles=2);
    get_clk_rst_vif();
    `uvm_info(get_type_name(),$sformatf("Reset %0d cycles",cycles),UVM_LOW)
    clk_rst_vif.apply_reset(.reset_width_clks(cycles));
  endtask
endclass
