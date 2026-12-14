#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/tools.sh"

cd "$SCRIPT_DIR" || exit 1

validate_input() {
  if [ $# -ne 1 ] || ! [[ "$1" =~ ^[1-4]$ ]]; then
    echo "Ошибка: Скрипт должен запускаться с одним параметром (1, 2, 3 или 4)."
    echo "1 - Все записи, отсортированные по коду ответа"
    echo "2 - Все уникальные IP, встречающиеся в записях"
    echo "3 - Все запросы с ошибками (код ответа — 4хх или 5хх)"
    echo "4 - Все уникальные IP, которые встречаются среди ошибочных запросов."
    return 1
  fi
  return 0
}

main() {
  local method=$1
  
  case $method in
    1) sort_by_status ;;
    2) all_unique_ip ;;
    3) sort_by_error ;;
    4) all_unique_ip_with_error ;;
  esac
}

if validate_input "$@"; then
  main "$@"
  exit 0
else
  exit 1
fi