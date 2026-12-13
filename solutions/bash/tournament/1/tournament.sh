#!/usr/bin/env bash

set -o pipefail

matches_filename="${1:-/dev/stdin}"

declare -A Name MP W D L P

function win() {
  Name["${1}"]="${1}"
  ((MP["${1}"]++))
  ((W["${1}"]++))
  ((P["${1}"] += 3))
}

function loss {
  Name["${1}"]="${1}"
  ((MP["${1}"]++))
  ((L["${1}"]++))
}

function draw {
  Name["${1}"]="${1}"
  ((MP["${1}"]++))
  ((D["${1}"]++))
  ((P["${1}"]++))
}

function tally() {
  case "${result}" in
  win)
    win "${home}"
    loss "${away}"
    ;;
  loss)
    loss "${home}"
    win "${away}"
    ;;
  draw)
    draw "${home}"
    draw "${away}"
    ;;
  esac
}

while IFS=";" read -r home away result; do tally; done <"${matches_filename}"

echo "Team                           | MP |  W |  D |  L |  P"
for team in "${!Name[@]}"; do
  printf "%-30s | %2d | %2d | %2d | %2d | %2d\n" "${Name[${team}]}" "${MP[${team}]}" "${W[${team}]}" "${D[${team}]}" "${L[${team}]}" "${P[${team}]}"
done | sort -t'|' -k6,6rn # No sort in Bash :-(
