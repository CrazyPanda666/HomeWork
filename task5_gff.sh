#!/bin/bash
# Скрипт извлекает левые границы unprocessed_pseudogene из аннотации GENCODE.
# Результат записывается в terminal_task/results/result.tsv

# === ШАГ 1: Создаём структуру папок ===
mkdir -p terminal_task/results

# === ШАГ 2: Пути к файлам ===
INPUT="gencode.v41.basic.annotation.gff3"
OUTPUT="terminal_task/results/result.tsv"

# === ШАГ 3: Проверка, что входной файл существует ===
if [[ ! -f "$INPUT" ]]; then
  echo "Ошибка: файл $INPUT не найден."
  echo "Сначала скачайте и разархивируйте его:"
  echo "  wget -P data https://ftp.ebi.ac.uk/pub/databases/gencode/Gencode_human/release_41/gencode.v41.basic.annotation.gff3.gz"
  echo "  gunzip data/gencode.v41.basic.annotation.gff3.gz"
  exit 1
fi

echo "Начинаем обработку файла $INPUT ..."

# === ШАГ 4: Основной конвейер обработки ===
awk -F'\t' '$3 == "gene" && $9 ~ /gene_type=unprocessed_pseudogene/' "$INPUT" | \
  cut -f1,4,5,7,9 | \
  awk -F'\t' 'BEGIN{OFS="\t"} {
    # Из 5-й колонки (attributes) вытаскиваем gene_name
    n = split($5, attrs, ";")
    for (i=1; i<=n; i++) {
      if (attrs[i] ~ /^gene_name=/) {
        sub(/^gene_name=/, "", attrs[i])
        $5 = attrs[i]
        break
      }
    }
    # Модифицируем координаты: $2=start, $3=end, $4=strand
    if ($4 == "+") {
      $3 = $2 + 1
    } else if ($4 == "-") {
      $2 = $3
      $3 = $2 + 1
    }
    print $1, $2, $3, $4, $5
  }' > "$OUTPUT"

# === ШАГ 5: Отчёт о результате ===
echo "Готово! Результат записан в $OUTPUT"
echo "Строк в результате: $(wc -l < "$OUTPUT")"
