#!/usr/bin/env bash

digits=${1// /}

declare -i sum_of_digits=0
declare -i digit_count=0

for (( i=${#digits}-1; i >=0; i-- )); do
    d=${digits:i:1}

    if [[ ! "${d}" == [[:digit:]] ]] ; then
        echo "false"
        exit
    fi

    sum_of_digits+=d

    if (( (digit_count % 2) != 0 )) ; then
        sum_of_digits+=d
        if (( d >= 5 )) ; then
          sum_of_digits+=-9
        fi
    fi

    digit_count+=1
done

((digit_count > 1 && (sum_of_digits % 10) == 0)) && echo "true" || echo "false"