#!/usr/bin/env bash

[[ $# -ne 1 || ! $1 =~ ^[[:digit:]]+$ ]] && echo "Usage: leap.sh <year>" && exit 1

(($1 % 400 == 0 || $1 % 4 == 0 && $1 % 100 != 0)) && echo true || echo false
