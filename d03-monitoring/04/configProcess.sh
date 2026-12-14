#!/bin/bash

readonly DEFAULT_FG1=4
readonly DEFAULT_BG1=6
readonly DEFAULT_FG2=1
readonly DEFAULT_BG2=3
readonly CONFIG_FILE="./config.conf"

NAME_COLOR=("white" "red" "green" "blue" "purple" "black")

translate_name_color() {
  local color_num=$1
  echo "${NAME_COLOR[$((color_num - 1))]}"
}

load_config() {
  if [[ -f "$CONFIG_FILE" ]]; then
    source "$CONFIG_FILE"
  fi
}

is_valid_color() {
  local value="$1"
  [[ "$value" =~ ^[1-6]$ ]]
}

fix_color_value() {
  local conf_val1=$1
  local conf_val2=$2
  local default_val1=$3
  if is_valid_color "$conf_val1" && [[ "$conf_val1" -ne "$conf_val2" ]]; then
    echo "$conf_val1"
# Защита от ситуации, когда дефолтное значение совпадает со вторым цветом
  elif [[ "$default_val1" -eq "$conf_val2" ]]; then
    local i=1
    while [[ $i -le 6 ]]; do
      if [[ $i -ne "$conf_val2" ]]; then
        echo "$i"
        return
      fi
      ((i++))
    done
  else
    echo "$default_val1"
  fi
}

print_color_line() {
  local label=$1
  local conf_val=$2
  local final_val=$3
  local default_val=$4
  
  echo -n "$label = "
  if [[ "$conf_val" == "$final_val" ]]; then
    echo "$conf_val ($(translate_name_color "$conf_val"))"
  elif [[ "$default_val" == "$final_val" ]]; then
    echo "default ($(translate_name_color "$final_val"))"
  else
    echo "dynamic ($(translate_name_color "$final_val"))"
  fi
}

print_color_scheme() {
  local bg1=$1
  local fg1=$2
  local bg2=$3
  local fg2=$4
  local conf_bg1=$5
  local conf_fg1=$6
  local conf_bg2=$7
  local conf_fg2=$8
  
  echo ""
  print_color_line "Column 1 background" "$conf_bg1" "$bg1" "$DEFAULT_BG1"
  print_color_line "Column 1 font color" "$conf_fg1" "$fg1" "$DEFAULT_FG1"
  print_color_line "Column 2 background" "$conf_bg2" "$bg2" "$DEFAULT_BG2"
  print_color_line "Column 2 font color" "$conf_fg2" "$fg2" "$DEFAULT_FG2"
}
