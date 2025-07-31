#!/usr/bin/env bash

if (( $# != 1 )); then
  echo "Usage: $0 <person>"
  exit 1
fi

name=${1}
echo "Hello, ${name}"
