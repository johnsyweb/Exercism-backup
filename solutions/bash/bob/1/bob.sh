#!/usr/bin/env bash

function shouting() {
  [[ "${1}" =~ [[:upper:]] ]] && [[ ! "${1}" =~ [[:lower:]] ]] && return 0 || return 1
}

function questioning() {
  [[ "${1}" =~ \?[[:space:]]*$ ]] && return 0 || return 1
}

function silence() {
  [[ "${1//[[:space:]]/}" == "" ]] && return 0 || return 1
}

if shouting "${1}" && questioning "${1}"; then
  echo "Calm down, I know what I'm doing!"
elif shouting "${1}"; then
  echo "Whoa, chill out!"
elif questioning "${1}"; then
  echo "Sure."
elif silence "${1}"; then
  echo "Fine. Be that way!"
else
  echo "Whatever."
fi
