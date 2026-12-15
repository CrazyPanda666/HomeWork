#!/bin/bash

# Извлекаем указанные столбцы из файла и сохраняем их в новый файлик

awk '{print $1,$9}' access.log > status_codes.txt

#Меняем значения ошибок с 4** на CLIENR_ERROR
sed -nE '/4[0-9]{2}/ { s/ 4[0-9]{2}/ CLIENT_ERROR/; p; } ' access.log > 
errors.$

#цикл поиска и и подсчёта обращений для уникальных IP
for IP in $(awk '{print $1}' status_codes.txt | sort -u); do
  count=$(grep -F "$IP" status_codes.txt | wc -l)
  echo "$IP : $count" done
