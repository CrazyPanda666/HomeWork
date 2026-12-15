#!/bin/bash

#Меняем регистр на нижний и убираем все знаки препинания

tr '[:upper:]' '[:lower:]' < text.txt | sed 's/[^a-z0-9 ]//g' > clean.txt echo '________CLEAN_FILE______________' cat 
clean.txt

#Считаем количество вхождений каждого слова и в отдельном файле выводим 5 наиболее часто встречающихся

awk '{ for (i=1;i<=NF; i++) freq[$i]++ } END {for (w in freq) print w ": " freq[w] }' clean.txt\
 | sort -k2 -nr |head -n 5 > top.txt
cat top.txt

#Словарик

API_URL="https://api.dictionaryapi.dev/api/v2/entries/en" for word_1 in $(awk -F: 'NR<=5 {print $1}' top.txt); do
  echo " $word_1 "
  definition=$(curl -s "$API_URL/$word_1" \
      | grep -o '"definition":"[^"]*' \ head -n 1 \ cut -d'"' -f4)
  if [ -n "$definition" ]; then
      echo " $definition"
  else
      echo " (определение не найдено или произошла ошибка)"
  fi
done
