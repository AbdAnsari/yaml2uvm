############################################################
# COMMANDS
############################################################
# make compile                           - Compile design
# make run VSEQ=smoke_vseq           - Run single test
# make run VSEQ=smoke_vseq DUMP=1    - Run with waveform
# make regress                           - Run regression
# make regress DUMP=1                    - With waves
# make cov                               - Coverage report
# make merge_cov                         - Merge regression coverage
# make clean                             - Clean all files
# make help                              - Show this help

############################################################
# USER CONTROLS
############################################################

TEST      ?= test
VSEQ      ?= smoke_vseq
SEED      ?= $$RANDOM
VERB      ?= UVM_HIGH
COV       ?= line+cond+fsm+branch+tgl
DUMP      ?= 0

SIMV      = simv
LOG_DIR   = logs
COV_DIR   = simv.vdb
REG_DIR   = regression_data

############################################################
# PATHS
############################################################

DESIGN_DIR = ../design_files
IF_DIR     = ../interfaces
TB_DIR     = ../tb_files

############################################################
# FILE LISTS
############################################################

GLOBAL_DEFINES = \

INTERFACE_FILES = \
	$(IF_DIR)/clk_rst_if.sv \
	$(IF_DIR)/wr_if.sv \
	$(IF_DIR)/rd_if.sv

DESIGN_FILES = \
	$(DESIGN_DIR)/sync_fifo.sv

PKG_FILES = \
	$(TB_DIR)/pkg/fifo_tb_chk_pkg.sv \
	$(TB_DIR)/agents/wr_agent/wr_agent_pkg.sv \
	$(TB_DIR)/agents/rd_agent/rd_agent_pkg.sv \
	$(TB_DIR)/env/env_pkg.sv \
	$(TB_DIR)/tb_test/test_pkg.sv

TOP_FILE = ../top.sv

############################################################
# DEFAULT
############################################################

all: clean compile run

############################################################
# CLEAN
############################################################
clean:
	@echo "Cleaning build files..."
	@rm -rf $(SIMV) *.daidir csrc *.log *.key *.vpd \
	        *.fsdb *.fsdb.* $(COV_DIR) urgReport \
	        $(LOG_DIR) $(REG_DIR) vc_hdrs.h ucli.key \
	        verdiLog novas.* *.rc *.conf
	@echo "Clean complete!"

############################################################
# COMPILE
############################################################
compile:
	@echo "=========================================="
	@echo "Compiling with VCS..."
	@echo "=========================================="
	vcs -full64 -sverilog \
		-ntb_opts uvm-1.2 \
		-lca \
		-kdb_elab \
		+acc +vpi \
		-debug_access+all \
		-timescale=1ns/1ns \
		-cm $(COV) \
		-cm_dir $(COV_DIR) \
		-P $${VERDI_HOME}/share/PLI/VCS/LINUX64/novas.tab \
		$${VERDI_HOME}/share/PLI/VCS/LINUX64/pli.a \
		+incdir+$(DESIGN_DIR)/Include \
		+incdir+$(TB_DIR) \
		+incdir+$(TB_DIR)/pkg \
		+incdir+$(TB_DIR)/agents/wr_agent \
		+incdir+$(TB_DIR)/agents/wr_agent/wr_sequences \
		+incdir+$(TB_DIR)/agents/rd_agent \
		+incdir+$(TB_DIR)/agents/rd_agent/rd_sequences \
		+incdir+$(TB_DIR)/env \
		+incdir+$(TB_DIR)/env/virtual_sequences \
		+incdir+$(TB_DIR)/tb_test \
		$(GLOBAL_DEFINES) \
		$(INTERFACE_FILES) \
		$(DESIGN_FILES) \
		$(PKG_FILES) \
		$(TOP_FILE) \
		-o $(SIMV)
	@echo "=========================================="
	@echo "  Compilation complete!"
	@echo "=========================================="

############################################################
# RUN
############################################################
run:
	@mkdir -p $(LOG_DIR)
	$(eval ACTUAL_SEED := $(if $(filter $$RANDOM,$(SEED)),$(shell echo $$RANDOM),$(SEED)))
	@echo "=========================================="
	@echo "Running: VSEQ=$(VSEQ) SEED=$(ACTUAL_SEED)"
	@echo "=========================================="
ifeq ($(DUMP),1)
	./$(SIMV) \
		-cm $(COV) \
		+UVM_TESTNAME=$(TEST) \
		+VSEQ=$(VSEQ) \
		+ntb_random_seed=$(ACTUAL_SEED) \
		+UVM_VERBOSITY=$(VERB) \
		+FSDB_NAME=$(VSEQ)_$(ACTUAL_SEED).fsdb \
		-l $(LOG_DIR)/$(TEST)_$(VSEQ)_seed$(ACTUAL_SEED).log
else
	./$(SIMV) \
		-cm $(COV) \
		+UVM_TESTNAME=$(TEST) \
		+VSEQ=$(VSEQ) \
		+ntb_random_seed=$(ACTUAL_SEED) \
		+UVM_VERBOSITY=$(VERB) \
		-l $(LOG_DIR)/$(TEST)_$(VSEQ)_seed$(ACTUAL_SEED).log
endif
	@echo "=========================================="
	@echo "  Log: $(LOG_DIR)/$(TEST)_$(VSEQ)_seed$(ACTUAL_SEED).log"
	@echo "=========================================="

############################################################
# REGRESSION
############################################################

ITERATIONS ?= 5
VSEQ_LIST  ?= \
    smoke_vseq \
    write_then_read_vseq \
    simultaneous_wr_rd_vseq \
    fill_and_drain_vseq \
    overflow_test_vseq \
    underflow_test_vseq \
    reset_mid_op_vseq \
    almost_flags_vseq

regress: compile
	@mkdir -p $(LOG_DIR)
	@mkdir -p $(REG_DIR)
	@echo "=========================================="
	@echo "  Starting Regression"
	@echo "  Sequences: $(words $(VSEQ_LIST))"
	@echo "  Iterations: $(ITERATIONS) each"
	@echo "=========================================="
	@for vseq in $(VSEQ_LIST); do \
		for i in $$(seq 1 $(ITERATIONS)); do \
			RAND_SEED=$$(echo $$RANDOM); \
			RUN_ID=$${vseq}_seed$${RAND_SEED}; \
			DUMP_ARG=$$( [ "$(DUMP)" = "1" ] && echo "+FSDB_NAME=$(REG_DIR)/$$RUN_ID.fsdb" || echo "" ); \
			echo "Launching $$RUN_ID"; \
			./$(SIMV) +UVM_TESTNAME=$(TEST) +VSEQ=$$vseq \
				+ntb_random_seed=$$RAND_SEED \
				+UVM_VERBOSITY=$(VERB) \
				$$DUMP_ARG \
				-cm $(COV) -cm_dir $(REG_DIR)/$$RUN_ID.vdb \
				-l $(LOG_DIR)/$$RUN_ID.log -q & \
		done; \
		wait; \
	done
	@echo "=========================================="
	@echo "  Regression complete!"
	@echo "=========================================="
	@python3 regress_summary.py

############################################################
# COVERAGE
############################################################
cov:
	@urg -dir $(COV_DIR)
	@echo "Coverage report: urgReport/dashboard.html"

merge_cov:
	@urg -dir $(COV_DIR) -dir $(REG_DIR)/*.vdb -dbname merged_regress.vdb
	@echo "Merged: urgReport/dashboard.html"

############################################################
# HELP
############################################################
help:
	@echo "=========================================="
	@echo "UVM TB Generator — fifo_tb"
	@echo "=========================================="
	@echo "  make compile"
	@echo "  make run VSEQ=smoke_vseq"
	@echo "  make run VSEQ=smoke_vseq SEED=12345 DUMP=1"
	@echo "  make regress ITERATIONS=3"
	@echo "  make regress DUMP=1"
	@echo "  make cov"
	@echo "=========================================="

.PHONY: all clean compile run cov regress merge_cov help
