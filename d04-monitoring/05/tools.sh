#!/bin/bash

readonly LOG_FILES="../04/access_day*.log"

sort_by_status() {
  echo "1 - Все записи, отсортированные по коду ответа:"
  # Выводим все строки и сортируем по ключу (-k9,9) (-k9,9: начать ключ с Поз1=9 (9 столбец) и завершить на Поз2=9) численно (-n)
  awk '{print $0}' $LOG_FILES | sort -k9,9n
}

all_unique_ip() {
  echo "2 - Все уникальные IP, встречающиеся в записях:"
  awk '{print $1}' $LOG_FILES | sort -u
}

sort_by_error() {
  echo "3 - Все запросы с ошибками (код ответа — 4хх или 5хх):"
  awk '$9 >= 400 && $9 <= 599 {print $0}' $LOG_FILES
}

all_unique_ip_with_error() {
  echo "4 - Все уникальные IP, которые встречаются среди ошибочных запросов:"
  awk '$9 >= 400 && $9 <= 599 {print $1}' $LOG_FILES | sort -u
}