#!/bin/zsh
# Wait until no other msolve holds more than 20 GB, then run the decisive
# full 37-variable landing computation.  Killed once already by memory
# pressure while the swarm was at full extension.
cd "$(dirname "$0")"
while true; do
  BIG=$(ps -eo rss,comm | awk '$2 ~ /msolve/ && $1 > 20000000' | wc -l)
  if [ "$BIG" -eq 0 ]; then break; fi
  sleep 120
done
echo "start $(date)" > cone_full37_ALL.log
msolve -g 1 -t 12 -v 1 -f cone_full37_ALL_p331.ms -o cone_full37_ALL_lead.out >> cone_full37_ALL.log 2>&1
echo "msolve exit $? at $(date)" >> cone_full37_ALL.log
