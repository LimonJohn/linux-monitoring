#!/bin/bash

readonly NAME_LEN=4

get_space_root_free() {
  df -B1 / | awk 'NR==2{printf "%.0f", $4/2^30}'
}

check_free_space(){
  local freeSpace=$(get_space_root_free)
  if [ "$freeSpace" -le 1 ]; then
    echo "Ошибка: Недостаточно свободного места." >&2
    return 1
  # else
  #   echo "$(get_space_root_free)"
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
  local full_path="${base_dir}/${dir_name}_${current_date}"

  mkdir -p "$full_path"
  # create_log "DIR " "$full_path" "-"
  
  echo "$full_path"
}

gen_file() {
  local target_dir=$1
  local chars=$2
  local ext=$3
  local index=$4
  local current_date=$5
  local size_kb=$6

  local file_name=$(gen_name "$chars" "$index")
  local full_path="${target_dir}/${file_name}_${current_date}.${ext}"

  # dd if=/dev/zero of="$full_path" bs=1024 count="$size_kb" status=none
  fallocate -l "$((size_kb * 1024))" "$full_path"
  # create_log "FILE" "$full_path" "${size_kb}kb"

  echo "$full_path"
}