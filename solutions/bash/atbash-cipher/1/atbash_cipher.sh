#!/usr/bin/env bash

function encode() {
    phrase="${1}"
    output=""
    alphabet="abcdefghijklmnopqrstuvwxyz"

    for ((i = 0; i < ${#phrase}; i++)); do
        letter="${phrase:i:1}"
        letters=${alphabet%%"${letter,,}"*}
        if ((${#letters} < ${#alphabet})); then
            output+=${alphabet:$((${#alphabet} - ${#letters} - 1)):1}
        elif [[ "${letter}" = [[:digit:]] ]]; then
            output+="${letter}"
        fi
    done

    echo "${output}"
}

function chunk() {
    phrase="${1}"
    n=${2}
    retval=""
    for ((i = 0; i < ${#phrase}; i += n)); do
        retval+=" ${phrase:i:n}"
    done
    echo "${retval:1}"
}

encoded="$(encode "${2}")"
if [[ "${1}" == "encode" ]]; then
    chunk "${encoded}" 5
else
    echo "${encoded}"
fi
