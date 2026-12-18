#!/bin/bash
# Samples every 10 s on one node: time, job cgroup memory [GB], summed and largest RSS of the cp2k ranks [GB],
# MemAvailable of the node [GB] and, on the first node, the line count of the CP2K output; usage: sample_memory.sh <out file>
OUT=$1; NODE=$(hostname -s); LOG=memory_$NODE.txt
CG=$(cut -d: -f3 /proc/self/cgroup | grep -o '.*/job_[0-9]*')
echo "# time cgroup_GB rss_sum_GB rss_max_GB memavail_GB out_lines" > $LOG
while true; do
  CGM=$(awk '{printf "%.1f", $1/1e9}' /sys/fs/cgroup$CG/memory.current 2>/dev/null)
  RSS=$(ps -C cp2k.psmp -o rss= | awk '{s+=$1; if($1>m)m=$1} END{printf "%.1f %.1f", s/1e6, m/1e6}')
  AV=$(awk '/MemAvailable/{printf "%.1f", $2/1e6}' /proc/meminfo)
  NL=$(wc -l < $OUT 2>/dev/null)
  echo "$(date +%H:%M:%S) $CGM $RSS $AV $NL" >> $LOG
  sleep 10
done
