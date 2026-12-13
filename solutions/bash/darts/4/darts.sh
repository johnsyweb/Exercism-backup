#!/usr/bin/env bash

function ensure_numeric() {
  [[ ${1} =~ ^[+-]?([0-9]+([.][0-9]*)?|\.[0-9]+)$ ]]
}

function die() {
  echo "${1}"
  exit 1
}

for arg in "${1}" "${2}"; do
  ensure_numeric "${arg}" || die "Non-numeric: ${arg}"
done

# In this exercise, I learned that Bash is not suited to arithmetic beyond basic
# integers. So learned some BC(1)
bc << EOF
scale=10
a = ${1}
b = ${2}
r = sqrt(a^2 + b^2)
score = 0
if (r <= 1) {
  score = 10
} else if (r <= 5) {
  score = 5
} else if (r <= 10) {
  score = 1 
}
print score, "\n"
EOF