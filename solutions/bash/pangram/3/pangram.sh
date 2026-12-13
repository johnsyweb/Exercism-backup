#!/usr/bin/env bash

alphabet="abcdefghijklmnopqrstuvwxyz"
[[ -z ${alphabet//[${1,,}]/} ]] && echo true || echo false