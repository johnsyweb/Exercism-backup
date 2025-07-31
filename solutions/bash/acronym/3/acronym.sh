#!/usr/bin/env bash

break_on_hyphen="${1//-/ }"
ignore_punctuation="${break_on_hyphen//[[:punct:]]/}"
for word in ${ignore_punctuation}; do
  acronym+="${word:0:1}"
done
echo "${acronym^^}" # uppercase