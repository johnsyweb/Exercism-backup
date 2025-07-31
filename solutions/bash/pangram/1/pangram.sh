#!/usr/bin/env bash

alphabet="abcdefghijklmnopqrstuvwxyz"
lowercase_phrase="${1,,}"

for (( i=0; i<${#alphabet}; i++ )); do
  if [[ ! "${lowercase_phrase}" =~ ${alphabet:i:1} ]] ; then
    echo false
    exit
  fi 
done

echo true