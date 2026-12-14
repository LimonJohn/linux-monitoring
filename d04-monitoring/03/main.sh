#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/tools.sh"

cd "$SCRIPT_DIR" || exit 1

readonly MAX_SEARCH_DEPTH=14

validate_input() {
  if [ $# -ne 1 ] || ! [[ "$1" =~ ^[1-3]$ ]]; then
    echo "Ошибка: Скрипт должен запускаться с одним параметром (1, 2 или 3)."
    echo "1 - Очистка по лог-файлу"
    echo "2 - Очистка по дате и времени создания"
    echo "3 - Очистка по маске имени"
    return 1
  fi
  return 0
}

main() {
  local method=$1
  
  case $method in
    1) clean_by_log ;;
    2) clean_by_time ;;
    3) clean_by_mask ;;
  esac
}

if validate_input "$@"; then
  main "$@"
  exit 0
else
  exit 1
fi
