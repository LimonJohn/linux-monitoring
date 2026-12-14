#!/bin/bash

source "./tools.sh"
source "./colorize.sh"
source "./configProcess.sh"

readonly SCRIPT_PARAM_COUNT=0

main() {
  load_config
  
  conf_fg1="$column1_font_color"
  conf_bg1="$column1_background"
  conf_fg2="$column2_font_color"
  conf_bg2="$column2_background"

  fg1=$(fix_color_value "$conf_fg1" "$conf_bg1" "$DEFAULT_FG1")
# fg1 вместо conf_fg1, чтобы менять только одно значение:
  bg1=$(fix_color_value "$conf_bg1" "$fg1" "$DEFAULT_BG1")
  fg2=$(fix_color_value "$conf_fg2" "$conf_bg2" "$DEFAULT_FG2")
  bg2=$(fix_color_value "$conf_bg2" "$fg2" "$DEFAULT_BG2")

  echo -e "$(get_info "$bg1" "$fg1" "$bg2" "$fg2")"
  echo -e "$(print_color_scheme "$bg1" "$fg1" "$bg2" "$fg2" \
          "$conf_bg1" "$conf_fg1" "$conf_bg2" "$conf_fg2")"
}

if [ $# -eq $SCRIPT_PARAM_COUNT ]; then
  main
  exit 0
else
  echo "Ошибка: Скрипт не поддерживает параметры" >&2
  exit 1
fi

