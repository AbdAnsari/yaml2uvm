package fifo_tb_chk_pkg;
  typedef enum {
    chk_none, chk_smoke, chk_write_then_read, chk_simultaneous_wr_rd,
    chk_fill_and_drain, chk_overflow_test, chk_underflow_test,
    chk_reset_mid_op, chk_almost_flags
  } fifo_tb_chk_mode_e;
  function string chk_mode_to_string(fifo_tb_chk_mode_e mode);
    case(mode)
      chk_none:               return "chk_none";
      chk_smoke:              return "chk_smoke";
      chk_write_then_read:    return "chk_write_then_read";
      chk_simultaneous_wr_rd: return "chk_simultaneous_wr_rd";
      chk_fill_and_drain:     return "chk_fill_and_drain";
      chk_overflow_test:      return "chk_overflow_test";
      chk_underflow_test:     return "chk_underflow_test";
      chk_reset_mid_op:       return "chk_reset_mid_op";
      chk_almost_flags:       return "chk_almost_flags";
      default:                return "UNKNOWN";
    endcase
  endfunction
endpackage
