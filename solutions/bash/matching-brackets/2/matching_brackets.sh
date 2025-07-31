#!/usr/bin/env bash

bracket_stack=""
result=true

function ends_with() {
  [[ "${1}" == *"${2}" ]]
}

function pop_opening() {
  echo "${1%"${2}"}"
}

declare -A opening=(
  [']']='['
  ['}']='{'
  [')']='('
)

for ((i = 0; i < ${#1}; i++)); do
  c="${1:i:1}"
  case "${c}" in
  '[' | '{' | '(')
    bracket_stack+="${c}"
    ;;
  ']' | '}' | ')')
    if ends_with "${bracket_stack}" "${opening["${c}"]}"; then
      bracket_stack=$(pop_opening "${bracket_stack}" "${opening["${c}"]}")
    else
      result=false
    fi
    ;;
  esac
done

if [[ -z ${bracket_stack} ]]; then
  echo "${result}"
else
  echo false
fi
