#!/bin/bash
#SBATCH --ntasks-per-node=12
#SBATCH --cpus-per-task=16
#SBATCH --exclusive
#SBATCH --no-requeue
# 0265 hcp Y RI-RS RPA ENERGY_FORCE (first force evaluation of the 0182 cell optimisation) with memory sampling
# usage: sbatch -N 2 -D <run dir> run_force.sbatch <input> <runtime tag>
D=/scratch/hpc-prf-dyncrys/eprop2d1_Jan/29_RPA_RIRS_small_cell_full_kp/0265_rpa_force_memory_estimate
export CP2K_DATA_DIR=$D/source/data OMP_NUM_THREADS=16 OMP_STACKSIZE=256M
source /etc/profile >/dev/null 2>&1; module load chem CP2K/2026.2-foss-2025b-cpu >/dev/null 2>&1
ulimit -s unlimited
srun --overlap -N $SLURM_NNODES --ntasks-per-node=1 -c 1 --mem=0 $D/sample_memory.sh ${1%.inp}.out &
srun --overlap -c $SLURM_CPUS_PER_TASK $D/runtime_$2/cp2k.sh -i $1 -o ${1%.inp}.out
