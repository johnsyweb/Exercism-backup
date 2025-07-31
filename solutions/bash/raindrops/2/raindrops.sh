#!/usr/bin/env bash

declare -a raindrops
raindrops=([3]="Pling" [5]="Plang" [7]="Plong")

for factor in "${!raindrops[@]}"; do
    (("$1" % "${factor}" == 0)) && output+="${raindrops[${factor}]}"
done

echo "${output:-${1}}"
