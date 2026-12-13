#!/usr/bin/env bash

function ensure_numeric() {
  [[ ${1} =~ ^[+-]?([0-9]+([.][0-9]*)?|\.[0-9]+)$ ]]
}
 
function die() {
  echo "${1}" >&2
  exit 1
}

[[ ${#} -eq 2 ]] || die "Usage: $0 <x> <y>"
for arg in "${@:1:2}"; do
  ensure_numeric "${arg}" || die "Non-numeric: ${arg}"
done

bc << EOBC # Ideally, this would be in a separate source file
#/usr/bin/env bc
scale=10
a = ${1}
b = ${2}
r_squared = a^2 + b^2
r = 0
if (r_squared > 0) { # workaround output : bc: out of memory
  r = sqrt(r_squared)
}
if (r <= 1) {
  10
} else if (r <= 5) {
  5
} else if (r <= 10) {
  1
} else {
  0
}
EOBC