#!/bin/bash

get_info() {
  local bgName=$1
  local fgName=$2
  local bgValue=$3
  local fgValue=$4
  
  colorize "HOSTNAME" "$(get_hostname)" "$bgName" "$fgName" "$bgValue" "$fgValue"
  colorize "TIMEZONE" "$(get_timezone)" "$bgName" "$fgName" "$bgValue" "$fgValue"
  colorize "USER" "$(get_username)" "$bgName" "$fgName" "$bgValue" "$fgValue"
  colorize "OS" "$(get_os)" "$bgName" "$fgName" "$bgValue" "$fgValue"
  colorize "DATE" "$(get_date)" "$bgName" "$fgName" "$bgValue" "$fgValue"
  colorize "UPTIME" "$(get_uptime)" "$bgName" "$fgName" "$bgValue" "$fgValue"
  colorize "UPTIME_SEC" "$(get_uptime_sec)" "$bgName" "$fgName" "$bgValue" "$fgValue"
  colorize "IP" "$(get_ip)" "$bgName" "$fgName" "$bgValue" "$fgValue"
  colorize "MASK" "$(get_mask)" "$bgName" "$fgName" "$bgValue" "$fgValue"
  colorize "GATEWAY" "$(get_gateway)" "$bgName" "$fgName" "$bgValue" "$fgValue"
  colorize "RAM_TOTAL" "$(get_ram_total)" "$bgName" "$fgName" "$bgValue" "$fgValue"
  colorize "RAM_USED" "$(get_ram_used)" "$bgName" "$fgName" "$bgValue" "$fgValue"
  colorize "RAM_FREE" "$(get_ram_free)" "$bgName" "$fgName" "$bgValue" "$fgValue"
  colorize "SPACE_ROOT" "$(get_space_root)" "$bgName" "$fgName" "$bgValue" "$fgValue"
  colorize "SPACE_ROOT_USED" "$(get_space_root_used)" "$bgName" "$fgName" "$bgValue" "$fgValue"
  colorize "SPACE_ROOT_FREE" "$(get_space_root_free)" "$bgName" "$fgName" "$bgValue" "$fgValue"
}

get_hostname() {
  hostname
}

get_timezone() {
  timedatectl | awk 'NR==4{print $3 " UTC " $5$6}' | sed 's/)//'
}

get_username() {
  whoami
}

get_os() {
  cat /etc/issue | awk 'NR==1{print $1,$2,$3}'
}

get_date() {
  date "+%d %B %Y %T"
}

get_uptime() {
  uptime -p | sed 's/up //'
}

get_uptime_sec() {
  cat /proc/uptime | awk '{printf "%.0f", $1}'
}

get_ip() {
  hostname -I | awk '{print $1}'
}

get_mask() {
  ifconfig | grep "netmask" | awk 'NR==1{print $4}'
}

get_gateway() {
  ip route | grep default | awk '{print $3}'
}

get_ram_total() {
  free -b | grep "Mem" | awk '{printf "%.3f GB", $2/2^30}'
}

get_ram_used() {
  free -b | grep "Mem" | awk '{printf "%.3f GB", $3/2^30}'
}

get_ram_free() {
  free -b | grep "Mem" | awk '{printf "%.3f GB", $4/2^30}'
}

get_space_root() {
  df -B1 / | awk 'NR==2{printf("%.2f MB", $2/2^20)}'
}

get_space_root_used() {
  df -B1 / | awk 'NR==2{printf "%.2f MB", $3/2^20}'
}

get_space_root_free() {
  df -B1 / | awk 'NR==2{printf "%.2f MB", $4/2^20}'
}
