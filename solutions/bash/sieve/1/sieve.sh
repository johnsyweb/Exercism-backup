#!/usr/bin/env bash

limit=${1}
declare -a candidates
for ((n = 0; n <= limit; n++)); do
  candidates+=("${n}") # Yes, I could use `seq` here but I'd rather not shell out
done
candidates[0]=0
candidates[1]=0

for ((c = 2; c * c <= limit; c++)); do
  if ((candidates[c])); then
    for ((multiple = c * 2; multiple <= limit; multiple += c)); do
      candidates[multiple]=0
    done
  fi
done

primes=""
for p in "${candidates[@]}"; do
  if ((p)); then
    if [[ -z $primes ]]; then
      primes="${p}"
    else
      primes+=" ${p}"
    fi
  fi
done

echo "${primes}"
