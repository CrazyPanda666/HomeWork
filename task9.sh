#!/bin/bash

touch document1.txt document2.txt document3.txt document4.txt document5.txt
mkdir renamed

ls document*.txt | while IFS= read -r f; do
  echo "Файл: $f"
  mv -v -- "$f" "renamed/$(printf '%s\n' $f| sed 's/^document/file/g')" done
ls -l renamed/
