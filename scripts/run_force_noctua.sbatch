#!/bin/bash
#SBATCH --exclusive
#SBATCH --no-requeue
# 0265 hcp Y RI-RS RPA ENERGY_FORCE (first force evaluation of the 0182 cell optimisation) with memory sampling, Noctua 2
# usage: sbatch -N <n> --ntasks-per-node=<r> --cpus-per-task=<t> -D <run dir> run_force_noctua.sbatch <input> <runtime tag>
D=/scratch/hpc-prf-dyncrys/eprop2d1_Jan/29_RPA_RIRS_small_cell_full_kp/0265_rpa_force_memory_estimate
module --force purge >/dev/null 2>&1; module load DefaultModules toolchain foss/2025b >/dev/null 2>&1
export CP2K_DATA_DIR=$D/source/data OMP_NUM_THREADS=$SLURM_CPUS_PER_TASK OMP_PLACES=cores OMP_PROC_BIND=close OPENBLAS_NUM_THREADS=1 OMP_STACKSIZE=256M
export LD_LIBRARY_PATH=$D/runtime_$2:/scratch/hpc-prf-dyncrys/eprop2d1_Jan/54_Claude/gw_p43_rpa_rirs_small_cell_full_kp/0000_build_noctua_f2/libint_l7/install/lib:$LD_LIBRARY_PATH
ulimit -s unlimited
srun --overlap -N $SLURM_NNODES --ntasks-per-node=1 -c 1 --mem=0 $D/sample_memory.sh ${1%.inp}.out &
srun --overlap -c $SLURM_CPUS_PER_TASK --cpu-bind=cores $D/runtime_$2/cp2k.psmp -i $1 -o ${1%.inp}.out > run.log 2>&1
echo "cp2k exit $?"
