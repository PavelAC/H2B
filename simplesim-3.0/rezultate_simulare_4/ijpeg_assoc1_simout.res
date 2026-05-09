sim-spred: SimpleScalar/PISA Tool Set version 3.0 of November, 2000.
Copyright (c) 1994-2000 by Todd M. Austin.  All Rights Reserved.
This version of SimpleScalar is licensed for academic non-commercial use only.

sim: command line: ./sim-spred -redir:sim rezultate_simulare_4/ijpeg_assoc1_simout.res -redir:prog rezultate_simulare_4/ijpeg_assoc1_progout.res -max:inst 20000000 -pred 1 -assoc 1 -lvpt 256 ../filess/ijpeg.ss ../sims/vigo.ppm -compression.quality 90 -compression.optimize_coding 0 -compression.smoothing_factor 90 -difference.image 1 -difference.x_stride 10 -difference.y_stride 10 -verbose 1 -GO.findoptcomp 

sim: simulation started @ Sun Apr  5 21:49:03 2026, options follow:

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
# -redir:sim     rezultate_simulare_4/ijpeg_assoc1_simout.res # redirect simulator output to file (non-interactive only)
# -redir:prog    rezultate_simulare_4/ijpeg_assoc1_progout.res # redirect simulated program output to file
-nice                       0 # simulator scheduling priority
-max:inst            20000000 # maximum number of inst's to execute
-memaddr                    0 # address type {0-instruction address| 1-memory address}
-pred                       1 # what to do {0-load value locality| 1-prediction}
-assoc                      1 # table type {0-dirrect mapped| 1-associative}
-history                    1 # maximum number of values memorized for a certain address
-lvpt                     256 # dimension of LVPT     
-contextual                 1 # type of predictor     
-pattern                    3 # size of pattern       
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

sim: ** simulation statistics **
sim_num_insn                  22462 # total number of instructions executed
valuePrediction                  85 # total number of correctly predicted values
classifiedPred                   96 # number of loads classified as predictable
classifiedUnpred               1352 # number of loads classified as unpredictable
predictable                      85 # correctly classified predictable loads
unpredictable                  1191 # correctly classified unpredictable loads
sim_num_refs                   5435 # total number of loads and stores executed
sim_num_loads                  1839 # total number of loads executed
T1                                0 # T1
T2                                0 # T2
sim_num_refs                   5435 # total number of loads and stores executed
sim_elapsed_time                  1 # total simulation time in seconds
sim_inst_rate            22462.0000 # simulation speed (in insts/sec)
sim_num_branches               3373 # total number of branches executed
sim_IPB                      6.6594 # instruction per branch
loadValueLocality                 0 # numarul de load-uri cu localitate de valoare
bpred_bimod.lookups            3373 # total number of bpred lookups
bpred_bimod.updates            3373 # total number of updates
bpred_bimod.addr_hits          2971 # total number of address-predicted hits
bpred_bimod.dir_hits           3160 # total number of direction-predicted hits (includes addr-hits)
bpred_bimod.misses              213 # total number of misses
bpred_bimod.jr_hits             111 # total number of address-predicted hits for JR's
bpred_bimod.jr_seen             114 # total number of JR's seen
bpred_bimod.jr_non_ras_hits.PP            0 # total number of address-predicted hits for non-RAS JR's
bpred_bimod.jr_non_ras_seen.PP            2 # total number of non-RAS JR's seen
bpred_bimod.bpred_addr_rate    0.8808 # branch address-prediction rate (i.e., addr-hits/updates)
bpred_bimod.bpred_dir_rate    0.9369 # branch direction-prediction rate (i.e., all-hits/updates)
bpred_bimod.bpred_jr_rate    0.9737 # JR address-prediction rate (i.e., JR addr-hits/JRs seen)
bpred_bimod.bpred_jr_non_ras_rate.PP    0.0000 # non-RAS JR addr-pred rate (ie, non-RAS JR hits/JRs seen)
bpred_bimod.retstack_pushes          116 # total number of address pushed onto ret-addr stack
bpred_bimod.retstack_pops          112 # total number of address popped off of ret-addr stack
bpred_bimod.used_ras.PP          112 # total number of RAS predictions used
bpred_bimod.ras_hits.PP          111 # total number of RAS hits
bpred_bimod.ras_rate.PP    0.9911 # RAS prediction rate (i.e., RAS hits/used RAS)

