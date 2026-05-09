sim-regpred: SimpleScalar/PISA Tool Set version 3.0 of November, 2000.
Copyright (c) 1994-2000 by Todd M. Austin.  All Rights Reserved.
This version of SimpleScalar is licensed for academic non-commercial use only.

sim: command line: ./sim-regpred -redir:sim rezultate_ex4/ijpeg_NEURAL_simout.res -redir:prog rezultate_ex4/ijpeg_NEURAL_progout.res -max:inst 10000000 -pred 3 -reg 99 -contextual 3 -neural 1 -pattern 4 -history 256 -k 3 ../filess/ijpeg.ss ../sims/vigo.ppm -compression.quality 90 -compression.optimize_coding 0 -compression.smoothing_factor 90 -difference.image 1 -difference.x_stride 10 -difference.y_stride 10 -verbose 1 -GO.findoptcomp 

sim: simulation started @ Tue Apr 28 10:42:23 2026, options follow:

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
# -redir:sim     rezultate_ex4/ijpeg_NEURAL_simout.res # redirect simulator output to file (non-interactive only)
# -redir:prog    rezultate_ex4/ijpeg_NEURAL_progout.res # redirect simulated program output to file
-nice                       0 # simulator scheduling priority
-max:inst            10000000 # maximum number of inst's to execute
-memaddr                    0 # address type {0-instr. address| 1-memory address}
-pred                       3 # what to do {0-not distinct locality| 1-prediction| 2-distinct locality| 3-register prediction}
-assoc                      1 # table type {0-dirrect mapped| 1-associative}
-history                  256 # maximum number of values memorized for an address
-lvpt                       4 # dimension of LVPT     
-contextual                 3 # predictor type {0-stride| 1-contextual| 2- histeresis  hybrid| 3- neural hybrid}
-pattern                    4 # size of pattern       
-reg                       99 # which register? If it's 0, all registers are used
-k                          3 # Neural History Behaviour 
-trainingType               0 # Training type         
-train                      0 # Training              
-iterations             10000 # Iterations            
-threshold                  0 # Threshold             
-automat                    0 # Automat               
-biti1                      0 # Biti1                 
-neural                     1 # Neural                

sim: ** starting functional simulation w/ predictors **

sim: ** simulation statistics **
sim_num_insn                  22462 # total number of instructions executed
sim_num_refs                   5435 # total number of loads and stores executed
sim_elapsed_time                  1 # total simulation time in seconds
sim_inst_rate            22462.0000 # simulation speed (in insts/sec)
sim_num_branches               3373 # total number of branches executed
sim_IPB                      6.6594 # instruction per branch
sim_num_loads                  1559 # total number of loads executed
loadValueLocality                 0 # total number of before seen load values
valuePrediction                   0 # total number of correctly predicted values
neuralValuePrediction          1083 # total number of correctly predicted register's values using neural network
NeuralTotalPrediction          1549 # total number of predicted register's values using neural network
classifiedPred                    0 # number of loads classified as predictable
classifiedUnpred               1549 # number of loads classified as unpredictable
predictable                       0 # correctly classified predictable loads
unpredictable                  1549 # correctly classified unpredictable loads

