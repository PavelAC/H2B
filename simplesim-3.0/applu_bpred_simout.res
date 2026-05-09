sim-bpred: SimpleScalar/PISA Tool Set version 3.0 of November, 2000.
Copyright (c) 1994-2000 by Todd M. Austin.  All Rights Reserved.
This version of SimpleScalar is licensed for academic non-commercial use only.

sim: command line: ./sim-bpred -redir:sim applu_bpred_simout.res -redir:prog applu_bpred_progout.res -max:inst 25000000 ../filess/applu.ss 

sim: simulation started @ Sun Mar 22 21:49:34 2026, options follow:

sim-bpred: This simulator implements a branch predictor analyzer.

# -config                     # load configuration from a file
# -dumpconfig                 # dump configuration to a file
# -h                    false # print help message    
# -v                    false # verbose operation     
# -d                    false # enable debug message  
# -i                    false # start in Dlite debugger
-seed                       1 # random number generator seed (0 for timer seed)
# -q                    false # initialize and terminate immediately
# -chkpt               <null> # restore EIO trace execution from <fname>
# -redir:sim     applu_bpred_simout.res # redirect simulator output to file (non-interactive only)
# -redir:prog    applu_bpred_progout.res # redirect simulated program output to file
-nice                       0 # simulator scheduling priority
-max:inst            25000000 # maximum number of inst's to execute
-bpred                  bimod # branch predictor type {nottaken|taken|bimod|2lev|comb}
-bpred:bimod     2048 # bimodal predictor config (<table size>)
-bpred:2lev      1 1024 8 0 # 2-level predictor config (<l1size> <l2size> <hist_size> <xor>)
-bpred:comb      1024 # combining predictor config (<meta_table_size>)
-bpred:ras                  8 # return address stack size (0 for no return stack)
-bpred:btb       512 4 # BTB config (<num_sets> <associativity>)

  Branch predictor configuration examples for 2-level predictor:
    Configurations:   N, M, W, X
      N   # entries in first level (# of shift register(s))
      W   width of shift register(s)
      M   # entries in 2nd level (# of counters, or other FSM)
      X   (yes-1/no-0) xor history and address for 2nd level index
    Sample predictors:
      GAg     : 1, W, 2^W, 0
      GAp     : 1, W, M (M > 2^W), 0
      PAg     : N, W, 2^W, 0
      PAp     : N, W, M (M == 2^(N+W)), 0
      gshare  : 1, W, 2^W, 1
  Predictor `comb' combines a bimodal and a 2-level predictor.



sim: ** starting functional simulation w/ predictors **
warning: syscall: sigvec ignored
warning: syscall: sigvec ignored
warning: syscall: sigvec ignored
warning: syscall: sigvec ignored
warning: syscall: sigvec ignored
warning: syscall: sigvec ignored

sim: ** simulation statistics **
sim_num_insn               25000000 # total number of instructions executed
sim_num_refs                4554911 # total number of loads and stores executed
sim_elapsed_time                  1 # total simulation time in seconds
sim_inst_rate          25000000.0000 # simulation speed (in insts/sec)
sim_num_branches             647387 # total number of branches executed
sim_IPB                     38.6168 # instruction per branch
bpred_bimod.lookups          647387 # total number of bpred lookups
bpred_bimod.updates          647387 # total number of updates
bpred_bimod.addr_hits        542679 # total number of address-predicted hits
bpred_bimod.dir_hits         543071 # total number of direction-predicted hits (includes addr-hits)
bpred_bimod.misses           104316 # total number of misses
bpred_bimod.jr_hits            8107 # total number of address-predicted hits for JR's
bpred_bimod.jr_seen            8148 # total number of JR's seen
bpred_bimod.jr_non_ras_hits.PP          379 # total number of address-predicted hits for non-RAS JR's
bpred_bimod.jr_non_ras_seen.PP          411 # total number of non-RAS JR's seen
bpred_bimod.bpred_addr_rate    0.8383 # branch address-prediction rate (i.e., addr-hits/updates)
bpred_bimod.bpred_dir_rate    0.8389 # branch direction-prediction rate (i.e., all-hits/updates)
bpred_bimod.bpred_jr_rate    0.9950 # JR address-prediction rate (i.e., JR addr-hits/JRs seen)
bpred_bimod.bpred_jr_non_ras_rate.PP    0.9221 # non-RAS JR addr-pred rate (ie, non-RAS JR hits/JRs seen)
bpred_bimod.retstack_pushes         7740 # total number of address pushed onto ret-addr stack
bpred_bimod.retstack_pops         7737 # total number of address popped off of ret-addr stack
bpred_bimod.used_ras.PP         7737 # total number of RAS predictions used
bpred_bimod.ras_hits.PP         7728 # total number of RAS hits
bpred_bimod.ras_rate.PP    0.9988 # RAS prediction rate (i.e., RAS hits/used RAS)

