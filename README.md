# Memory estimate of the d_lP derivative in RI-RS RPA forces and stress (CP2K)

Benchmark for the CP2K pull request that corrects the memory estimate of the analytic d_lP derivative in
`src/ri_rs/ri_rs_kp_forces_stress.F` (RI_RS_RPA forces and stress tensor with k-points).

## Test case

hcp yttrium (2 atoms), RI-RS RPA with GTH-HF-q11 and the QZ-RPA basis, 10x10x10 k-points (MACDONALD), RI_AO_RATIO 5,
RS_AO_RATIO 16, RUN_TYPE ENERGY_FORCE (first force evaluation of a cell optimisation).

- `inputs/Y_force.inp`, `inputs/BASIS_QZ_RPA`, `inputs/HF_POTENTIALS`: input, Y basis set and pseudopotential.
- `p1.patch`: the change of the pull request on top of the current CP2K master.
- `scripts/`: Slurm scripts (Otus and Noctua 2, PC2 Paderborn) and the memory sampler (`sample_memory.sh`, every 10 s: job
  cgroup memory, summed and largest RSS of the CP2K ranks, free node memory).
- `outputs/<run>/`: CP2K output, memory traces `memory_<node>.txt`.

## Results

| run | nodes, ranks x threads | memory per rank seen by CP2K | ranks per group | printed B(T) + thread buffers of rank 0 | measured peak of one rank | result |
|---|---|---|---|---|---|---|
| current CP2K master (Otus, job 4904126) | 2 normal, 12 x 16 | 66 GB (cgroup limit 61 GB) | – | not printed | 66.9 GB | killed (out of memory) in the d_lP derivative, no warning |

Further rows are added when the runs on Noctua 2 finish.
