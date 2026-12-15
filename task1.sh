#!/bin/bash
# Скрипт ищет email-адреса, содержащие русские буквы (кириллицу).

if [[ -z "$1" ]]; then
  echo "Использование: ./find_email.sh файл.txt"
  exit 1
fi

file=$1

if [[ ! -f "$file" ]]; then
  echo "Ошибка: файл '$file' не найден."
  exit 1
fi

echo "=== Email-адреса с русским доменом в файле $file ==="
grep -oE '[a-zA-Z0-9_.-]+@[a-zA-Z0-9_.-]+\.(ru|su|рф)' "$file"

