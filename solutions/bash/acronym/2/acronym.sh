#!/usr/bin/env bash

upper="${1^^}"
break_on_hyphen="${upper//-/ }"
ignore_characters="${break_on_hyphen//[_*]/}"
rest="${ignore_characters} "
while [[ "${rest}" != "" ]]; do
  acronym+="${rest:0:1}"
  rest="${rest#* }"
done

echo "${acronym// /}"