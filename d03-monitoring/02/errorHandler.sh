#!/bin/bash

validate_input() {
  if [ $# -ne 0 ]; then
    echo "Ошибка: Неверное количество параметров. Пример: $0" >&2 
    return 1
  fi

  return 0
}
