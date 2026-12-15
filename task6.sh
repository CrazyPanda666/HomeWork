#!/bin/bash

sed -E '/^[^"]*("[^"]*"[^"]*)*"[^"]*$/ s/$/"/' data_1.csv | sed 's/;/,/g;' > data_write.csv

awk -F, 'NF!=3 {print NR ":" $0 }' data_write.csv > bad_lines.csv
cat bad_lines.csv

{ IFS= read -r header
  while IFS= read -r line; do
   [ -z "$line" ] && continue
   printf '%s\n' "$line" | awk -F, ' NF==1 { next }
            NF!=3 { next }
   {
            gsub(/^"|"$/, "", $1)
            gsub(/^"|"$/, "", $2)
            gsub(/^"|"$/, "", $3)
            printf "Hello, my name is %s. I am %s years old and I live in %s.\n", $1, $2, $3 }'
  done
} < data_write.csv > sentences.csv
