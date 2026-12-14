#!/bin/bash

readonly SCRIPT_PARAM_COUNT=4

is_valid_color() {
  local value="$1"
  [[ "$value" =~ ^[1-6]$ ]]
}

check_colors_match() {
  local bg=$1
  local fg=$2
  
  if [ "$bg" -eq "$fg" ]; then
    echo -e "Ошибка: Цвет фона и шрифта не должны совпадать. Оба цвета = $bg\n`
            `Запустите скрипт заново с корректными параметрами.\n`
            `Пример: $0 1 3 4 2" >&2
    return 1
  fi
  return 0
}



validate_input() {
  if [ $# -ne $SCRIPT_PARAM_COUNT ]; then
    echo -e "Ошибка: Неверное количество параметров. Получено: $#\n`
            `Запустите скрипт заново с корректными параметрами.\n`
            `Пример: $0 1 3 4 2" >&2
    return 1
  fi

  for param in "$@"; do
    if ! is_valid_color "$param"; then
      echo -e "Ошибка: Параметры должны быть числами от 1 до 6. Получено: '$param'\n`
              `Запустите скрипт заново с корректными параметрами.\n`
              `Пример: $0 1 3 4 2" >&2
      return 1
    fi
  done
  
  if ! check_colors_match "$1" "$2"; then
    return 1
  fi
  
  if ! check_colors_match "$3" "$4"; then
    return 1
  fi
  
  return 0
}
