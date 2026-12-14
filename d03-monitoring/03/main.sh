#!/bin/bash

source "./errorHandler.sh"
source "./tools.sh"
source "./colorize.sh"

if validate_input "$@"; then
  echo -e "$(get_info "$1" "$2" "$3" "$4")"
  exit 0
else
  exit 1
fi

