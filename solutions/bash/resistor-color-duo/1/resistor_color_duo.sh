#!/usr/bin/env bash

function colour_value() {
  COLOURS=(Black Brown Red Orange Yellow Green Blue Violet Grey White)
  for value in "${!COLOURS[@]}"; do
    if [[ "${1,,}" == "${COLOURS[value],,}" ]]; then
      echo "${value}"
      return
    fi
  done
  return 1
}

function error() {
  echo "${*}"
  exit 1
}

tens=$(colour_value "${1}") || error "invalid color"
ones=$(colour_value "${2}") || error "invalid color"
echo $((tens * 10 + ones))
