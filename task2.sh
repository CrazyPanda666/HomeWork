#!/bin/bash

#Извлекаем указанные столбцы из файла и сохраняем их в новый файли
awk -F, '{print $4 * $5}' products.csv | sort -nr

#Удаляем Stock=0 и сохраняем в другой csv файл
sed -E '/^([^,]*,){4}[[:space:]]*"?0"?[[:space:]]*(,|$)/d' products.csv > avail$

#Цикл поиска товаров, которые стоят больше 100
while IFS= read -r line; do
  case "$line" in
    ID,*) continue ;;
  esac
  printf '%s\n' "$line" | awk -F, '$4 + 0 > 100 { print $2 }'
done < available_products.csv
