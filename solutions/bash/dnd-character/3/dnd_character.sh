#!/usr/bin/env bash

function modifier() {
  echo $((${1} / 2 - 5))
}

function roll_d6() {
  echo $((RANDOM % 6 + 1))
}

function sum_top_three_from_four_rolls() {
  declare -i sum=0
  declare -i lowest=6
  for _ in {1..4}; do
    next=$(roll_d6)
    sum+=${next}
    [[ ${next} -lt ${lowest} ]] && lowest=${next}
  done
  echo $((sum - lowest))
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
