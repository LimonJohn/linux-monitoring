#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/tools.sh"

cd "$SCRIPT_DIR" || exit 1

validate_input() {
  if [ $# -ne 0 ]; then
    echo "Ошибка: Скрипт должен запускаться без параметров."
    return 1
  fi
  return 0
}

create_log() {
  local day_num=$1
  local day_str=$(printf "%02d" "$day_num")
  local filename="access_day${day_num}.log"
  
  # Генерируем случайное число записей от 100 до 1000: RANDOM % (max - min + 1) + min 
  local num_entries=$((RANDOM % 901 + 100)) 
  
  # Время в секундах от начала дня (00:00:00). 
  local current_seconds=0 
  
  # Очищаем или создаем файл
  > "$filename" 

  for ((i=0; i<num_entries; i++)); do
    # Увеличиваем время (шаг от 1 до 80 секунд)
    # 1000 записей * 80 сек = 80000 сек максимум. 
    # В сутках 86400 секунд, значит мы не выйдем за рамки дня.
    current_seconds=$((current_seconds + RANDOM % 80 + 1))

    # Высчитываем часы, минуты и секунды
    local hh=$((current_seconds / 3600))
    local mm=$(((current_seconds % 3600) / 60))
    local ss=$((current_seconds % 60))

    # Формируем дату (возьмем, условно Апрель 2026 года)
    local date_str="${day_str}/Apr/2026:$(printf "%02d:%02d:%02d" "$hh" "$mm" "$ss") +0000"

    # Получаем данные из tools.sh
    local ip=$(create_ip)
    local method=$(create_method)
    local url=$(create_url)
    local status=$(create_status)
    local bytes=$(create_bytes)
    local referer=$(create_referer)
    local agent=$(create_agent)

    # Записываем строку в формате Nginx Combined
    echo "$ip - - [$date_str] \"$method $url HTTP/1.1\" $status $bytes \"$referer\" \"$agent\"" >> "$filename"
  done

  echo "Сгенерирован $filename: $num_entries записей."
}

main() {
  echo "Начинаем генерацию логов..."

  for day in {1..5}; do
    create_log "$day"
  done

  echo "Генерация завершена."
}

if validate_input "$@"; then
  main "$@"
  exit 0
else
  exit 1
fi