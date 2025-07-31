#!/usr/bin/env bash

function ensure_numeric() {
  [[ ${1} =~ ^[+-]?([0-9]+([.][0-9]*)?|\.[0-9]+)$ ]]
}

function die() {
  echo "${1}" >&2
  exit 1
}

for arg in "${@:1:2}"; do
  ensure_numeric "${arg}" || die "Non-numeric: ${arg}"
done

bc ./darts.bc <<< "${1}
${2}
"
