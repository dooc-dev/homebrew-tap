#!/bin/sh
# Point the formula at a published dooc release.
# usage: update.sh <version> <SHA256SUMS file> [formula]
set -eu

version=$1
sums=$2
formula=${3:-Formula/dooc.rb}

if ! printf '%s\n' "$version" | grep -Eqx '[0-9]+\.[0-9]+\.[0-9]+'; then
  echo "Invalid version: $version" >&2
  exit 1
fi

next=$(mktemp)
trap 'rm -f "$next"' EXIT

awk -v version="$version" '
  function fail(message) { print message > "/dev/stderr"; failed = 1; exit 1 }
  NR == FNR { hashes[$2] = $1; next }
  /^  version "/ { sub(/"[^"]*"/, "\"" version "\""); versions++ }
  /^ *url "/ {
    asset = $2
    gsub(/^.*\/|"$/, "", asset)
    if (length(hashes[asset]) != 64 || hashes[asset] !~ /^[0-9a-f]+$/)
      fail("Missing or invalid checksum for " asset)
    sub(/dooc-v[0-9.]+\//, "dooc-v" version "/")
    urls++
  }
  /^ *sha256 "/ { sub(/"[^"]*"/, "\"" hashes[asset] "\""); checksums++ }
  { print }
  END {
    if (!failed && (versions != 1 || urls != 4 || checksums != 4))
      fail("Expected one version and four archives in the formula")
  }
' "$sums" "$formula" > "$next"

cat "$next" > "$formula"
