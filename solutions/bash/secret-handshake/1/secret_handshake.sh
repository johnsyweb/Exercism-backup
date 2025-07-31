#!/usr/bin/env bash

ACTIONS=('wink' 'double blink' 'close your eyes' 'jump')
shake=""
flags=${1}
for ((i = 0; i < ${#ACTIONS}; i++)); do
    if (((2 ** i) & flags)); then
        if ((16 & flags)); then
            [[ -z "${shake}" ]] || shake=",${shake}"
            shake="${ACTIONS[i]}${shake}"
        else
            [[ -z "${shake}" ]] || shake+=","
            shake+="${ACTIONS[i]}"
        fi
    fi
done

echo "${shake}"
