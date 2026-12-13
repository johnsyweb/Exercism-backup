#!/usr/bin/env bash

while getopts ilnvx flag; do
  case "${flag}" in
  i) shopt -s nocasematch ;;
  l) only_name=true ;;
  n) line_numbers=true ;;
  v) invert=true ;;
  x) whole_line=true ;;
  ?) echo "Unexpected flag: ${flag}" ;;
  esac
done

shift $((OPTIND - 1))

pattern="${1}"
if [[ -n "${whole_line}" ]]; then
  pattern="^${pattern}$"
fi
shift

[[ ${#} -gt 1 ]] && multiple_files=true
for filename in "${@}"; do
  line_number=0
  while read -r line; do
    ((line_number++))
    if [[ -z "${invert}" && "${line}" =~ ${pattern} ]] || [[ -n "${invert}" && ! "${line}" =~ ${pattern} ]]; then
      if [[ -n "${only_name}" ]]; then
        echo "${filename}"
      else
        [[ -n "${multiple_files}" ]] && echo -n "${filename}:"
        [[ -n "${line_numbers}" ]] && echo -n "${line_number}:"
        echo "${line}"
      fi
      [[ -z "${multiple_files}" || -z "${only_name}" ]] || break
    fi
  done <"${filename}"
done
