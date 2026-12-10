#!/bin/sh
set -e
git config core.hooksPath .githooks
echo "Installed Brace git hooks: core.hooksPath = $(git config --get core.hooksPath)"
