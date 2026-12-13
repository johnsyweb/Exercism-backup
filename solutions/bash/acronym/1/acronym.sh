#!/usr/bin/env bash

upper="${1^^}"
break_on_hyphen="${upper//-/ }"
remove_underscores="${break_on_hyphen//_/}"
rest="${remove_underscores} "
while [[ "${rest}" != "" ]]; do
  acronym+="${rest:0:1}"
  rest="${rest#* }"
done

echo "${acronym// /}"