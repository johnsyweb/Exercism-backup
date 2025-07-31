#!/usr/bin/env bash

rolls=("${@}")
number_of_rolls="${#}"
score=0
frame_index=0

function ensure_valid() {
  (("${1}" >= 0)) || die "Negative roll is invalid"
  (("${1}" <= 10)) || die "Pin count exceeds pins on the lane"
}

function die() {
  echo "${@}" >&2
  exit 1
}

function frame_score() {
  echo $((rolls[frame_index] + rolls[frame_index + 1]))
}

function is_strike() {
  [[ ${rolls[frame_index]} == 10 ]]
}

function strike_bonus() {
  echo $((rolls[frame_index + 1] + rolls[frame_index + 2]))
}

function is_spare() {
  [[ $(frame_score) == 10 ]]
}

function spare_bonus() {
  echo $((rolls[frame_index + 2]))
}

for ((frame = 0; frame < 10; frame++)); do
  ((frame_index < number_of_rolls)) || die "Score cannot be taken until the end of the game"
  ensure_valid "${rolls[frame_index]}"

  if is_strike; then
    ((frame_index + 1 < number_of_rolls)) || die "Score cannot be taken until the end of the game"
    ensure_valid "${rolls[frame_index + 1]}"
    if ((rolls[frame_index + 1] == 10)); then
      ((frame_index + 2 < number_of_rolls)) || die "Score cannot be taken until the end of the game"
      ensure_valid "${rolls[frame_index + 2]}"
    else
      ensure_valid "$(strike_bonus)"
    fi
    ((score += 10 + $(strike_bonus)))
    ((frame_index += 1))
    ((frame == 9)) && ((frame_index += 2))
  elif is_spare; then
    ((frame_index + 2 < number_of_rolls)) || die "Score cannot be taken until the end of the game"
    ((score += 10 + $(spare_bonus)))
    ((frame_index += 2))
    ((frame == 9)) && ((frame_index += 1))
  else
    ensure_valid "$(frame_score)"
    ((score += $(frame_score)))
    ((frame_index += 2))
  fi

done

((frame_index == number_of_rolls)) || die "Cannot roll after game is over"

echo $score
