#!/usr/bin/env bash

function ensure_numeric() {
  [[ ${1} =~ ^[+-]?([0-9]+([.][0-9]*)?|\.[0-9]+)$ ]]
}

function die() {
  echo "${1}"
  exit 1
}

for arg in "${@}" ; do
  ensure_numeric "${arg}" || die "Non-numeric: ${arg}"
done

# In this exercise, I learned that Bash is not suited to arithmetic beyond basic
# integers.
# I like to keep to one language per source file, so the calculation is 
# extracted to a .bc file.
bc ./darts.bc <<< "${1}
${2}"
