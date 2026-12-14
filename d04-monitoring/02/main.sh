#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/tools.sh"

cd "$SCRIPT_DIR" || exit 1

readonly SCRIPT_PARAM_COUNT=3
readonly CHAR_MAX_NAME=7
readonly CHAR_MAX_EXT=3
readonly MAX_DIRS=100

is_numeric() {
  local value=$1
  [[ "$value" =~ ^[0-9]+$ ]]
}

is_latin() {
  local value=$1
  [[ "$value" =~ ^[a-zA-Z]+$ ]]
}

# Parameter 1 is a list of English alphabet letters used in folder names
# Parameter 2 — the list of English alphabet letters used in the
# file name and extension
# Parameter 3 — file size
validate_input() {
  local errMsg="Запустите скрипт заново с корректными параметрами.\nПример: sudo $0 az az.az 3Mb"

  if [ $# -ne $SCRIPT_PARAM_COUNT ]; then
    echo -e "Ошибка: Неверное количество параметров. Получено: $#\n`
            `$errMsg" >&2
    return 1
  fi

  if ! is_latin "$1" || [ ${#1} -gt $CHAR_MAX_NAME ]; then
    echo -e "Ошибка: Параметр '$1' должен состоять из латинских букв`
            ` (не более $CHAR_MAX_NAME знаков).\n`
            `$errMsg" >&2
    return 1
  fi

  if ! [[ $2 =~ ^[a-zA-Z]{1,$CHAR_MAX_NAME}\.[a-zA-Z]{1,$CHAR_MAX_EXT}$ ]]; then
     echo -e "Ошибка: Параметр '$2' должен состоять из латинских букв`
            ` (имя до $CHAR_MAX_NAME знаков, расширение до $CHAR_MAX_EXT).\n`
            `$errMsg" >&2
    return 1
  fi

  if ! [[ "$3" =~ ^[0-9]+Mb$ ]] || [ ${3%Mb} -gt 100 ]; then
    echo -e "Ошибка: Неверный параметр '$3'.`
            `Не более '100Mb'.\n`
            `$errMsg" >&2
    return 1
  fi

  return 0
}

main() {
  local start_time_sec=$(date +%s)
  local start_time_str=$(date "+%Y-%m-%d %H:%M:%S")

  local dir_chars=$1
  local file_params=$2
  local file_size=${3%Mb}

  local file_chars="${file_params%.*}"
  local file_ext="${file_params#*.}"
  local current_date=$(get_date)
  local created_dirs=0

  echo "Сбор списка доступных директорий для записи..."
  mapfile -t valid_dirs < <(echo "$(find_dir)")

  if [ ${#valid_dirs[@]} -eq 0 ]; then
     echo "Ошибка: Не найдено доступных директорий для записи." >&2
     return 1
  fi

  echo "Начало генерации..."

  while [ $created_dirs -lt $MAX_DIRS ]; do
    check_free_space || break

    local rand_idx=$(( RANDOM % ${#valid_dirs[@]} ))
    local base_dir="${valid_dirs[$rand_idx]}"

    # Добавляем слеш в конец пути, если его нет
    [[ "${base_dir}" != */ ]] && base_dir="${base_dir}/"
    local current_dir_path=$(gen_dir "$base_dir" "$dir_chars" "$created_dirs" "$current_date")
    create_log "DIR " "$current_dir_path" "-"

    local files_in_dir=$(( RANDOM % 15 + 1 )) 
    
    for (( j=0; j<files_in_dir; j++ )); do
      check_free_space || break
      local current_file_path=$(gen_file "$current_dir_path" "$file_chars" "$file_ext" "$j" "$current_date" "$file_size")
      create_log "FILE" "$current_file_path" "${file_size}Mb"
    done
    
    ((created_dirs++))
  done

  local end_time_sec=$(date +%s)
  local end_time_str=$(date "+%Y-%m-%d %H:%M:%S")
  local duration=$((end_time_sec - start_time_sec))
  local result_msg="Время работы: Начало $start_time_str | Конец $end_time_str | Затрачено ${duration} сек."

  echo "Успех! Подробности в script.log"
  echo "$result_msg"
  echo "---------------------------------------------------" >> script.log
  echo "$result_msg" >> script.log
}

if validate_input "$@"; then
  main "$@"
  exit 0
else
  exit 1
fi