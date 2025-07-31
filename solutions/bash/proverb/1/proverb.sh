#!/usr/bin/env bash

goal=${1}
shift
want=${goal}

while [[ -n "${1}" ]]; do
  lost="${1}"
  shift
  echo "For want of a ${want} the ${lost} was lost."
  want="${lost}"
done

if [[ -n "${goal}" ]]; then
  echo "And all for the want of a ${goal}."
fi
