#!/usr/bin/env bash

function modifier() {
  n=${1}
  declare -i modifier=$(((n - 10) / 2))
  if ((n < 10 && n % 2)); then
    modifier+=-1 # Round down for those negative, odd values
  fi
  echo ${modifier}
}

function roll_d6() {
  echo $((RANDOM % 6 + 1))
}

function sum_top_three_from_four_rolls() {
  declare -a rolls
  rolls[0]=0 # Keep the smallest at the start, to discard
  for n in {1..4}; do
    next=$(roll_d6)
    if [[ ${rolls[0]} -lt $next ]]; then
      rolls[n]=${next}
    else
      rolls[n]=${rolls[0]}
      rolls[0]=${next}
    fi
  done
  echo $((rolls[1] + rolls[2] + rolls[3]))
}

function generate() {
  for ability in strength dexterity constitution intelligence wisdom charisma; do
    score=$(sum_top_three_from_four_rolls)
    echo "${ability} ${score}"
    [[ "${ability}" == "constitution" ]] && hitpoints=$((10 + $(modifier "${score}")))
  done
  echo "hitpoints ${hitpoints}"
}

if [[ "modifier" == "${1}" ]]; then
  modifier "${2}"
else
  generate
fi
