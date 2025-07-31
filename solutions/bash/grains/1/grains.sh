#!/usr/bin/env bash

if [[ ${1} == "total" ]] ; then
    printf "%u\n" $((2 ** 64 - 1))
elif (( 0<${1} && ${1}<=64 )) ; then
    printf "%u\n" $((2 ** (${1} - 1)))
else
    echo "Error: invalid input"
    exit 1
fi
