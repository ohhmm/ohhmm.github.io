#!/bin/bash
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
if (( $# == 0 )); then
    set -- serve
fi
export BUNDLE_GEMFILE="$PWD/.jekyll/Gemfile"
export BUNDLE_PATH="${BUNDLE_PATH:-$PWD/.bundle/gems}"
if ! bundle check; then
    bundle install
fi
exec bundle exec jekyll "$@"
