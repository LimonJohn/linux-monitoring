#!/bin/bash

readonly NAME_LEN=5

check_free_space(){
  local free_mb=$(df -m / | awk 'NR==2 {print $4}')
  if [ "$free_mb" -le 1024 ]; then
    echo "Ошибка: Недостаточно свободного места." >&2
    return 1
  fi

  return 0
}

create_log() {
  local type=$1
  local path=$2
  local size=$3
  
  echo "$(date "+%Y-%m-%d %H:%M:%S") | $type | $path | $size" >> script.log
}

get_date() {
  date "+%d%m%y"
}

gen_name() {
  local chars=$1
  local index=$2
  
  local base_len=${#chars}
  local target_len=$(( base_len > $NAME_LEN ? base_len : $NAME_LEN ))
  target_len=$(( target_len + index ))

  local last_char="${chars: -1}"
  local result="${chars:0:base_len-1}"

  local pad_count=$(( target_len - base_len + 1 ))
  for (( k=0; k<pad_count; k++ )); do
    result+="$last_char"
  done
  
  echo "$result"
}

gen_dir() {
  local base_dir=$1
  local chars=$2
  local index=$3
  local current_date=$4

  local dir_name=$(gen_name "$chars" "$index")

  # Мы не вводим путь вручную, поэтому лишний '/' для ситуации, когда путь не оканчивается на '/' не нужен
  local full_path="${base_dir}${dir_name}_${current_date}" 

  mkdir -p "$full_path" #2>/dev/null
  
  echo "$full_path"
}

gen_file() {
  local target_dir=$1
  local chars=$2
  local ext=$3
  local index=$4
  local current_date=$5
  local size_mb=$6

  local file_name=$(gen_name "$chars" "$index")
  local full_path="${target_dir}/${file_name}_${current_date}.${ext}"

  fallocate -l "$((size_mb * 2**20))" "$full_path" 2>/dev/null

  echo "$full_path"
}

find_dir() {
  find / -maxdepth 3 -type d 2>/dev/null | grep -vE "/bin|/sbin|/sys|/proc|/dev|/run"
}