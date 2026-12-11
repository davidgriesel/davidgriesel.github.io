#!/usr/bin/env bash
# Local preview with the legal notice details from .env (which git ignores).
cd "$(dirname "$0")" || exit 1
if [ -f .env ]; then set -a; . ./.env; set +a; else echo "No .env found: the legal notice shows placeholders."; fi
# The preview shows the projects and case studies even while hugo.toml switches them off on the live
# site, so they can be worked on. To see the site as it is live: HUGO_PARAMS_SHOWPROJECTSANDCASESTUDIES=false ./preview.sh
export HUGO_PARAMS_SHOWPROJECTSANDCASESTUDIES="${HUGO_PARAMS_SHOWPROJECTSANDCASESTUDIES:-true}"
exec hugo server -D "$@"
