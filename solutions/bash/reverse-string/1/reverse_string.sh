#!/usr/bin/env bash
# REV(1) would be cheating, right?
for ((i = ${#1}; i >= 0; i--)); do
  echo -n "${1:i:1}"
done
echo
