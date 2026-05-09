sim-cheetah: SimpleScalar/PISA Tool Set version 3.0 of November, 2000.
Copyright (c) 1994-2000 by Todd M. Austin.  All Rights Reserved.
This version of SimpleScalar is licensed for academic non-commercial use only.

Portions Copyright (C) 1989-1993 by Rabin A. Sugumar and Santosh G. Abraham.
sim: command line: ./sim-cheetah -redir:sim apsi_simout.res -redir:prog apsi_progout.res -max:inst 25000000 ../filess/apsi.ss 

sim: simulation started @ Sun Mar 22 20:25:22 2026, options follow:

sim-cheetah: This program implements a functional simulator driver for
Cheetah.  Cheetah is a cache simulation package written by Rabin Sugumar
and Santosh Abraham which can efficiently simulate multiple cache
configurations in a single run of a program.  Specifically, Cheetah can
simulate ranges of single level set-associative and fully-associative
caches.  See the directory libcheetah/ for more details on Cheetah.

# -config                     # load configuration from a file
# -dumpconfig                 # dump configuration to a file
# -h                    false # print help message    
# -v                    false # verbose operation     
# -d                    false # enable debug message  
# -i                    false # start in Dlite debugger
-seed                       1 # random number generator seed (0 for timer seed)
# -q                    false # initialize and terminate immediately
# -chkpt               <null> # restore EIO trace execution from <fname>
# -redir:sim     apsi_simout.res # redirect simulator output to file (non-interactive only)
# -redir:prog    apsi_progout.res # redirect simulated program output to file
-nice                       0 # simulator scheduling priority
-max:inst            25000000 # maximum number of inst's to execute
-refs                    data # reference stream to analyze, i.e., {none|inst|data|unified}
-R                        lru # replacement policy, i.e., lru or opt
-C                         sa # cache configuration, i.e., fa, sa, or dm
-a                          7 # min number of sets (log base 2, line size for DM)
-b                         14 # max number of sets (log base 2, line size for DM)
-l                          4 # line size of the caches (log base 2)
-n                          1 # max degree of associativity to analyze (log base 2)
-in                       512 # cache size intervals at which miss ratio is shown
-M                     524288 # maximum cache size of interest
-c                         16 # size of cache (log base 2) for DM analysis

libcheetah: ** simulation parameters **
libcheetah: LRU Set-associative caches being simulated
libcheetah: number of sets from 128 to 16384
libcheetah: maximum associativity is 2
libcheetah: line size is 16 bytes

sim: ** starting functional simulation **
warning: syscall: sigvec ignored
warning: syscall: sigvec ignored
warning: syscall: sigvec ignored
warning: syscall: sigvec ignored
warning: syscall: sigvec ignored
warning: syscall: sigvec ignored

sim: ** simulation statistics **
sim_num_insn                 110799 # total number of instructions executed
sim_num_refs                  45698 # total number of loads and stores executed
sim_elapsed_time                  1 # total simulation time in seconds
sim_inst_rate           110799.0000 # simulation speed (in insts/sec)

libcheetah: ** end of simulation **
Addresses processed: 51293
Line size: 16 bytes

Miss Ratios
___________

		Associativity
		1		2		
No. of sets
128		0.061704	0.045445	
256		0.057142	0.039869	
512		0.042169	0.034586	
1024		0.038563	0.033201	
2048		0.036457	0.032909	
4096		0.034800	0.032850	
8192		0.034800	0.032850	
16384		0.034800	0.032850	


