#!/bin/bash

# Цвет текста
readonly FG_WHITE='\033[37m'
readonly FG_RED='\033[31m'
readonly FG_GREEN='\033[32m'
readonly FG_BLUE='\033[34m'
readonly FG_PURPLE='\033[35m'
readonly FG_BLACK='\033[30m'

# Цвет фона
readonly BG_WHITE='\033[47m'
readonly BG_RED='\033[41m'
readonly BG_GREEN='\033[42m'
readonly BG_BLUE='\033[44m'
readonly BG_PURPLE='\033[45m'
readonly BG_BLACK='\033[40m'

# Сброс
readonly ENDCOLOR='\033[0m'

FG_COLOR=("$FG_WHITE" "$FG_RED" "$FG_GREEN" "$FG_BLUE" "$FG_PURPLE" "$FG_BLACK")
BG_COLOR=("$BG_WHITE" "$BG_RED" "$BG_GREEN" "$BG_BLUE" "$BG_PURPLE" "$BG_BLACK")

translate_fg_color() {
  local color_num=$1
  echo "${FG_COLOR[$((color_num - 1))]}"
}

translate_bg_color() {
  local color_num=$1
  echo "${BG_COLOR[$((color_num - 1))]}"
}

colorize() {
  local targetName=$1
  local targetValue=$2
  local bgNameColor=$3
  local fgNameColor=$4
  local bgValueColor=$5
  local fgValueColor=$6
  
  local name_color_bg=$(translate_bg_color "$bgNameColor")
  local name_color_fg=$(translate_fg_color "$fgNameColor")
  local value_color_bg=$(translate_bg_color "$bgValueColor")
  local value_color_fg=$(translate_fg_color "$fgValueColor")
  
  echo "${name_color_bg}${name_color_fg}${targetName}${ENDCOLOR}=\
${value_color_bg}${value_color_fg}${targetValue}${ENDCOLOR}"
}