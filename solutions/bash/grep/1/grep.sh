#!/usr/bin/env bash

# shellcheck disable=SC2094

while getopts ilnvx flag; do
  case "${flag}" in
  i) insensitive=true ;;
  l) only_name=true ;;
  n) line_numbers=true ;;
  v) invert=true ;;
  x) whole_line=true ;;
  ?) echo "Unexpected flag: ${flag}" ;;
  esac
done

shift $((OPTIND - 1))

pattern="${1}"
[[ -n "${insensitive}" ]] && pattern=${pattern^^}
shift

function emit_result() {
  local filename="${1}"
  local line_number="${2}"
  local line="${3}"
  local line_numbers="${4}"
  local only_name="${5}"
  local multiple_files="${6}"

  if [[ -n "${only_name}" ]]; then
    echo "${filename}"
  else
    [[ -n "${multiple_files}" ]] && echo -n "${filename}:"
    [[ -n "${line_numbers}" ]] && echo -n "${line_number}:"
    echo "${line}"
  fi
}

function do_grep() {
  local pattern="${1}"
  local filename="${2}"
  local insensitive="${3}"
  local only_name="${4}"
  local line_numbers="${5}"
  local invert="${6}"
  local whole_line="${7}"
  local multiple_files="${8}"
  local line_number=0

  function handle_result_and_look_for_more() {
    emit_result "${filename}" "${line_number}" "${line}" "${line_numbers}" "${only_name}" "${multiple_files}"
    [[ -z "${multiple_files}" || -z "${only_name}" ]] # should look for more lines in this file
  }

  while read -r line; do
    match_line="${line}"
    [[ -n "${insensitive}" ]] && match_line="${line^^}"
    ((line_number++))

    if [[ -z "${invert}" ]]; then
      if [[ -z "${whole_line}" && "${match_line}" =~ ${pattern} ]]; then
        handle_result_and_look_for_more || break
      elif [[ -n "${whole_line}" && "${match_line}" == "${pattern}" ]]; then
        handle_result_and_look_for_more || break
      fi
    else
      if [[ -z "${whole_line}" && ! "${match_line}" =~ ${pattern} ]]; then
        handle_result_and_look_for_more || break
      elif [[ -n "${whole_line}" && ! "${match_line}" == "${pattern}" ]]; then
        handle_result_and_look_for_more || break
      fi
    fi
  done <"${filename}"
}

[[ ${#} -gt 1 ]] && multiple_files=true
for filename in "${@}"; do
  do_grep "${pattern}" "${filename}" "${insensitive}" "${only_name}" "${line_numbers}" "${invert}" "${whole_line}" "${multiple_files}"
done
