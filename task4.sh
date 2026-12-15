#!/bin/bash

# Создаём пары "ключ"="значение"
sed 's/,/\n/g; s/{//g; s/}//g; s/ //g; s/"//g; s/:/=/g' config.json > config.env

#Добавляем к каждой строке в начало CONF_
awk '{print "CONF_" $0}' config.env > config_res.env

#Экспорт каждой строчки файла как перменных среды
IFS=$'\n' for line_1 in $(cat config_res.env);do
  export "$line_1" && echo "OK: $line_1" || echo "FAIL: $line_1" done
unset IFS
