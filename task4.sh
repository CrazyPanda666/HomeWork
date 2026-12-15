#!/bin/bash
# Скрипт ищет в GFF файле гены на минус цепи,
# название которых больше 3 букв и не начинается с A, Z, H.

if [[ -z "$1" ]]; then
  echo "Использование: ./find_genes.sh файл.gff"
  exit 1
fi

file=$1

if [[ ! -f "$file" ]]; then
  echo "Ошибка: файл '$file' не найден."
  exit 1
fi

echo "=== Гены на минус цепи (название > 3 букв, не начинается с A/Z/H) ==="

awk -F'\t' '
  $3 == "gene" && 
  $7 == "-" && 
  $9 ~ /gene_name=[^AZH][a-zA-Z0-9_]{3,}/ {
    # Извлекаем название гена
    match($9, /gene_name=([^;]+)/, arr)
    if (arr[1] != "") {
      print arr[1]
    }
  }
' "$file"
