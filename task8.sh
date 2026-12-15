#!/bin/bash

mkdir logs
cd logs

for N in {1..10}; do
  touch "log_$(printf '%02d' $N).txt"
  echo "Это лог номер $N" > "log_$(printf '%02d' $N).txt"
  cat "log_$(printf '%02d' $N).txt"
done

for i in {1..10}; do
    if [ $((i % 2)) -eq 0 ]; then
        rm -f "log_$(printf '%02d' $i).txt"
    fi
done
ls log_*.txt
