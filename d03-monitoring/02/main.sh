#!/bin/bash

source "./errorHandler.sh"
source "./tools.sh"

if validate_input "$@"; then
  INFO=$(get_info)
  echo "$INFO"
  log_info "$INFO"
  exit 0
else
  exit $?
fi
