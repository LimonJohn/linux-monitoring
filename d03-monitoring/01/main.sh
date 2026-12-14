#!/bin/bash

source "./errorHandler.sh"

if validate_input "$@"; then
  echo "$1"
  exit 0
else
  exit $?
fi
