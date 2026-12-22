#!/bin/sh
set -e

cd /srv/jekyll

# Install gems if Gemfile exists and dependencies are not satisfied
if [ -f Gemfile ]; then
  if ! bundle check >/dev/null 2>&1; then
    bundle install --jobs 4
  fi
fi

# Simple behavior: default or `serve` runs jekyll serve; otherwise run provided command
if [ -z "$1" ] || [ "$1" = "serve" ]; then
  shift || true
  JEKYLL_ARGS="--host 0.0.0.0 --incremental --future"
  exec bundle exec jekyll serve $JEKYLL_ARGS "$@"
else
  exec "$@"
fi

