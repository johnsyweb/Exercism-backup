#!/usr/bin/env bash

while getopts ilnvx flag; do
  case "${flag}" in
  i) shopt -s nocasematch ;;
  l) only_name=1 ;;
  n) line_numbers=1 ;;
  v) invert=1 ;;
  x) whole_line=1 ;;
  ?) echo "Unexpected flag: ${flag}" ;;
  esac
done

shift $((OPTIND - 1))

pattern="${1}"
((whole_line)) && pattern="^${pattern}$"
shift

((${#} > 1)) && multiple_files=1

for filename in "${@}"; do
  line_number=0
  while read -r line; do
    ((line_number++))
    if [[ -z "${invert}" && "${line}" =~ ${pattern} ]] || [[ -n "${invert}" && ! "${line}" =~ ${pattern} ]]; then # Oh for XOR!
      if ((only_name)); then
        echo "${filename}"
      else
        ((multiple_files)) && echo -n "${filename}:"
        ((line_numbers)) && echo -n "${line_number}:"
        echo "${line}"
      fi
      ((!multiple_files || !only_name)) || break
    fi
  done <"${filename}"
done
