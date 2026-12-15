#!/bin/bash

mkdir backup mkdir all_backups
for i in {1..7}; do
  dir="backup/day_$i"
  mkdir -p "backup/day_$i"
  mkdir -p "$dir"
  echo "Резервная копия за день $i" > "$dir/info.txt"
  cp -v "backup/day_$i/info.txt" "all_backups/info_day_$i.txt"
done

ls -l all_backups
