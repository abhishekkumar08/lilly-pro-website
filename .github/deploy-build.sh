#!/usr/bin/env bash
# Builds lilly-pro-website into ./_deploy for .github/workflows/deploy.yml (same command works locally).
set -euo pipefail
cd "$(dirname "$0")/.."
rm -rf _deploy && mkdir _deploy
git archive HEAD | tar -x -C _deploy
rm -rf _deploy/.github _deploy/.gitignore
