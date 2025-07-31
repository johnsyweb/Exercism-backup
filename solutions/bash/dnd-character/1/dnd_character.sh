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
  smallest=$(roll_d6)
  
  next=$(roll_d6)
  if [[ $smallest -lt $next ]]; then
    second=${next}
  else
    second=${smallest}
    smallest=${next}
  fi

  next=$(roll_d6)
  if [[ $smallest -lt $next ]]; then
    third=${next}
  else
    third=${smallest}
    smallest=${next}
  fi

  next=$(roll_d6)
  if [[ $smallest -lt $next ]]; then
    smallest=${next}
  fi

  echo $((smallest + second + third))
}

function generate() {
  strength=$(sum_top_three_from_four_rolls)
  dexterity=$(sum_top_three_from_four_rolls)
  constitution=$(sum_top_three_from_four_rolls)
  intelligence=$(sum_top_three_from_four_rolls)
  wisdom=$(sum_top_three_from_four_rolls)
  charisma=$(sum_top_three_from_four_rolls)
  constitution_modifier=$(modifier "${constitution}")
  hitpoints=$((10 + constitution_modifier))
  for ability in strength dexterity constitution intelligence wisdom charisma hitpoints; do
    echo "${ability} ${!ability}"
  done
}

if [[ "modifier" == ${1} ]]; then
  modifier "${2}"
else
  generate
fi
