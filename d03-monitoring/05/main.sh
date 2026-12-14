#!/bin/bash

source "./tools.sh"

readonly SCRIPT_PARAM_COUNT=1

validate_input() {
  if [ $# -ne $SCRIPT_PARAM_COUNT ]; then
    echo -e "Ошибка: Неверное количество параметров. Получено: $#\n`
            `Запустите скрипт заново с корректными параметрами.\n`
            `Пример: $0 /var/log/" >&2
    return 1
  fi

  if [[ "$1" != */ ]]; then
    echo -e "Ошибка: Неверный параметр '$1'.\n`
            `Запустите скрипт заново с корректными параметрами.\n`
            `Пример: $0 /var/log/" >&2
    return 1
  fi 

  if  [ ! -d "$1" ]; then
    echo -e "Ошибка: Директория '$1' не существует.\n`
            `Запустите скрипт заново с корректными параметрами." >&2
    return 1
  fi 

  return 0
}

if validate_input "$@"; then
  echo -e "$(get_info "$1")"
  exit 0
else
  exit 1
fi
