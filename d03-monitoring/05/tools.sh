#!/bin/bash

print_info() {
  echo "$1$2"
}

get_info() {
  local time_start=$(date +%s.%N)

  print_info "Total number of folders (including all nested ones) = "\
  "$(get_d_total "$1")"
  print_info "TOP 5 folders of maximum size arranged in desc`
  `ending order (path and size):\n" "$(get_d_top5_desc "$1")"
  print_info "Total number of files = " "$(get_f_total "$1")"
  print_info "Number of:\n" "$(get_f_total_by_type "$1")"
  print_info "TOP 10 files of maximum size arranged in desc`
  `ending order (path, size and type):\n" "$(get_f_top10_desc "$1")"
  print_info "TOP 10 executable files of the maximum size `
  `arranged in descending order (path, size and MD5 hash of file):\n"\
  "$(get_f_top10_desc_exec "$1")"
  print_info "Script execution time (in seconds) = " "$(exec_time "$time_start")"
}

get_d_total() {
  local total=$(find "$1" -type d | wc -l)
  echo $((total - 1))
}

get_d_top5_desc() {
  du -h "$1" --max-depth=1 | sort -hr | head -n 5 | nl -w1 -s' - '
}

get_f_total() {
  find "$1" -type f | wc -l  
}

get_f_total_by_type() {
  echo -n "Configuration files (with the .conf extension) = "
  find "$1" -type f -name "*.conf" | wc -l
  echo -n "Text files = "
  find "$1" -type f -name "*.txt" | wc -l
  echo -n "Executable files = "
  find "$1" -type f -executable | wc -l
  echo -n "Log files (with the extension .log) = "
  find "$1" -type f -name "*.log" | wc -l
  echo -n "Archive files = "
  find "$1" -type f -name "*.zip" -o -name "*.7z" -o -name "*.tar" -o -name "*.rar"\
   -o -name "*.gz" | wc -l
  echo -n "Symbolic links = "
  find "$1" -type l | wc -l
}

get_f_top10_desc() {
  find "$1" -type f -print0 \
  | xargs -0 du -h \
  | sort -hr \
  | head -n 10 \
  | while read -r size path; do
      type="${path##*.}"
      echo "$path, $size, $type"
    done \
  | nl -w1 -s' - '  
}

get_f_top10_desc_exec() {
  find "$1" -type f -executable -print0 \
  | xargs -0 du -h \
  | sort -hr \
  | head -n 10 \
  | while read -r size path; do
      hash=$(md5sum "$path" | awk '{ print $1 }')
      echo "$path, $size, $hash"
    done \
  | nl -w1 -s' - '
}

exec_time() {
  local time_start=$1
  local time_end=$(date +%s.%N)
  printf "%.1f" "$(awk "BEGIN {print $time_end-$time_start}")"
}
