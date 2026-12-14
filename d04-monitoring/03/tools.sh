#!/bin/bash

clean_by_log() {
  local log_file="script.log"
  
  if [ ! -f "$log_file" ]; then
    read -p "Файл script.log не найден. Введите полный путь к логу: " log_file
  fi

  if [ ! -f "$log_file" ]; then
    echo "Ошибка: Лог-файл не найден. Отмена." >&2
    exit 1
  fi

  echo "Начинаем очистку по лог-файлу $log_file..."
  
  awk '/DIR/ {print $6}' "$log_file" | sort -ru | while read -r target_path; do

    if [ -d "$target_path" ]; then
      rm -rf "$target_path"
      echo "Удалено: $target_path"
    fi
  done
  
  echo "Очистка по логу завершена."
}

clean_by_time() {
  echo "Введите временной промежуток (с точностью до минуты)."
  read -p "Начало (формат YYYY-MM-DD HH:MM): " start_time
  read -p "Конец  (формат YYYY-MM-DD HH:MM): " end_time

  if ! date -d "$start_time" >/dev/null 2>&1 || ! date -d "$end_time" >/dev/null 2>&1; then
    echo "Ошибка: Неверный формат времени. Используйте YYYY-MM-DD HH:MM." >&2
    exit 1
  fi

  echo "Поиск и удаление... (может занять некоторое время)"
  
  find / -maxdepth $MAX_SEARCH_DEPTH -type d -name "*_[0-9][0-9][0-9][0-9][0-9][0-9]" \
       -newermt "$start_time:00" ! -newermt "$end_time:59" 2>/dev/null | while read -r target_dir; do
    rm -rf "$target_dir"
    echo "Удалено: $target_dir"
  done
  
  echo "Очистка по времени завершена."
}

clean_by_mask() {
  read -p "Введите маску имени (например, az*_300326 или *_300326): " name_mask
  
  if [ -z "$name_mask" ]; then
    echo "Ошибка: Маска не может быть пустой." >&2
    exit 1
  fi

  echo "Поиск и удаление папок по маске '$name_mask'..."
  
  find / -maxdepth $MAX_SEARCH_DEPTH -type d -name "$name_mask" 2>/dev/null | while read -r target_dir; do
    rm -rf "$target_dir"
    echo "Удалено: $target_dir"
  done
  
  echo "Очистка по маске завершена."
}