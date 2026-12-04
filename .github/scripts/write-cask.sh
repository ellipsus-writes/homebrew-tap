#!/bin/sh
set -eu

: "${TOKEN:?the cask token}"
: "${CASK:?the cask file contents}"

case "${TOKEN}" in
  *[!a-z0-9-]*) echo "TOKEN is not a cask token: ${TOKEN}" >&2; exit 1 ;;
esac

file="Casks/${TOKEN}.rb"
mkdir -p Casks
printf '%s' "${CASK}" >"${file}"
[ -z "$(tail -c 1 "${file}")" ] || echo >>"${file}"
ruby -c "${file}"
echo "wrote ${file}"
