#!/bin/bash
# Скрипт ищет файлы, в названии которых есть "genome" или "GCA".

# Проверяем, что передана директория
if [[ -z "$1" ]]; then
  echo "Использование: ./find_files.sh /путь/к/директории"
  exit 1
fi

dir=$1

echo "=== Файлы с 'genome' в названии ==="
find "$dir" -type f -name "*genome*"

echo ""
echo "=== Файлы с 'GCA' в названии ==="
find "$dir" -type f -name "*GCA*"
