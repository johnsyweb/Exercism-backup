#!/usr/bin/env bash

function error() {
  echo "${*}"
  exit 1
}

[[ "${#}" == 2 ]] || error "Usage: hamming.sh <string1> <string2>"
[[ "${#1}" == "${#2}" ]] || error "strands must be of equal length"

declare -i distance

for ((i = 0; i < ${#1}; i++)); do
  [[ "${1:i:1}" == "${2:i:1}" ]] || distance+=1
done

echo "${distance:-0}"
