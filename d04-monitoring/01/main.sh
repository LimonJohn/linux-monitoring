#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/tools.sh"

cd "$SCRIPT_DIR" || exit 1

readonly SCRIPT_PARAM_COUNT=6
readonly CHAR_MAX_NAME=7
readonly CHAR_MAX_EXT=3

is_numeric() {
  local value=$1
  [[ "$value" =~ ^[0-9]+$ ]]
}

is_latin() {
  local value=$1
  [[ "$value" =~ ^[a-zA-Z]+$ ]]
}

# Parameter 1 is the absolute path.
# Parameter 2 is the number of subfolders.
# Parameter 3 is a list of English alphabet letters used in folder names
# Parameter 4 is the number of files in each created folder.
# Parameter 5 — the list of English alphabet letters used in the
# file name and extension
# Parameter 6 — file size
validate_input() {
  local errMsg="Запустите скрипт заново с корректными параметрами.\nПример: sudo $0 /opt/test 4 az 5 az.az 3kb"

  if [ $# -ne $SCRIPT_PARAM_COUNT ]; then
    echo -e "Ошибка: Неверное количество параметров. Получено: $#\n`
            `$errMsg" >&2
    return 1
  fi
  
  if [[ "$1" != /* ]]; then
    echo -e "Ошибка: Неверный параметр '$1'.\n`
            `$errMsg" >&2
    return 1
  fi

  if  [ ! -d "$1" ]; then
    echo -e "Ошибка: Директория '$1' не существует.\n`
            `$errMsg" >&2
    return 1
  fi

  if ! is_numeric "$2" || ! is_numeric "$4"; then
    echo -e "Ошибка: Параметры '$2' и '$4' должны быть числовыми.\n`
            `$errMsg" >&2
    return 1
  fi

  if ! is_latin "$3" || [ ${#3} -gt $CHAR_MAX_NAME ]; then
    echo -e "Ошибка: Параметр '$3' должен состоять из латинских букв`
            ` (не более 7 знаков).\n`
            `$errMsg" >&2
    return 1
  fi

  if ! [[ $5 =~ ^[a-zA-Z]{1,$CHAR_MAX_NAME}\.[a-zA-Z]{1,$CHAR_MAX_EXT}$ ]]; then
     echo -e "Ошибка: Параметр '$5' должен состоять из латинских букв`
            ` (имя до 7 знаков, расширение до 3).\n`
            `$errMsg" >&2
    return 1
  fi

  if ! [[ "$6" =~ ^[0-9]+kb$ ]] || [ ${6%kb} -gt 100 ]; then
    echo -e "Ошибка: Неверный параметр '$6'.`
            `Не более '100kb'.\n`
            `$errMsg" >&2
    return 1
  fi

  return 0
}

main() {
  local base_dir=$1
  local dir_count=$2
  local dir_chars=$3
  local file_count=$4
  local file_params=$5
  local file_size=${6%kb}

  local file_chars="${file_params%.*}"
  local file_ext="${file_params#*.}"
  local current_date=$(get_date)

  for (( i=0; i<dir_count; i++ )); do
    check_free_space || return 1
    local current_dir_path=$(gen_dir "$base_dir" "$dir_chars" "$i" "$current_date")
    create_log "DIR " "$current_dir_path" "-"

    for (( j=0; j<file_count; j++ )); do
      check_free_space || return 1
      local current_file_path=$(gen_file "$current_dir_path" "$file_chars" "$file_ext" "$j" "$current_date" "$file_size")
      create_log "FILE" "$current_file_path" "${file_size}kb"
    done
  done
  
  echo "Успех! Подробности в script.log"
}

if validate_input "$@"; then
  main "$@"
  exit 0
else
  exit 1
fi