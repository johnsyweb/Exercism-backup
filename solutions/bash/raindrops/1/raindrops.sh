#!/usr/bin/env bash

declare -A raindrops
raindrops=([3]="Pling" [5]="Plang" [7]="Plong")
output=""

for factor in 3 5 7; do
    if (("$1" % "${factor}" == 0)); then
        output="${output}${raindrops[${factor}]}"
    fi
done

echo "${output:-${1}}"
