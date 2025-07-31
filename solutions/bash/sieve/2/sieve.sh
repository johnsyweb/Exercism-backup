#!/usr/bin/env bash

limit=${1}
declare -a candidates
for ((n = 2; n <= limit; n++)); do
  candidates[n]="${n}"
done

for ((c = 2; c * c <= limit; c++)); do
  for ((multiple = c * 2; multiple <= limit; multiple += c)); do
    unset "candidates[${multiple}]"
  done
done

echo "${candidates[@]}"
