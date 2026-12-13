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
  echo "${*}" >&2
  exit 1
}

tens=$(colour_value "${1}") || error "invalid color (1)"
ones=$(colour_value "${2}") || error "invalid color (2)"
zeroes=$(colour_value "${3}") || error "invalid color (3)"
resistance=$(((tens * 10 + ones) * (10 ** zeroes)))

SI_PREFIXES=("" "kilo" "mega" "giga")
declare -i prefix_index=0
while ((resistance && resistance % 1000 == 0)); do
  resistance=$((resistance / 1000))
  prefix_index+=1
done

echo "${resistance} ${SI_PREFIXES[prefix_index]}ohms"
