#!/usr/bin/env bash

digits=$1
number_of_digits=${#digits}

for ((i = 0; i < ${#digits}; i++)); do
  sum=$((${digits:$i:1} ** number_of_digits + sum))
done

((sum == digits)) && echo true || echo false
