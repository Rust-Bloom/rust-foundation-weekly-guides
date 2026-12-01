#!/usr/bin/env bash
# Makes sure a member's pull request only adds or changes files inside members/<her-username>/.
set -euo pipefail

case "$ASSOCIATION" in
  OWNER|MEMBER|COLLABORATOR)
    echo "Pull request from the Rust Bloom team. Folder check skipped."
    exit 0 ;;
esac

author_lc=$(printf '%s' "$AUTHOR" | tr '[:upper:]' '[:lower:]')
failed=0

while IFS=$'\t' read -r status path rest; do
  [ -z "${status:-}" ] && continue
  # For renames, the new path is the last column.
  [ -n "${rest:-}" ] && path="$rest"
  path_lc=$(printf '%s' "$path" | tr '[:upper:]' '[:lower:]')
  case "$path_lc" in
    members/"$author_lc"/*) ;;
    *)
      echo "::error file=$path::This file is outside your folder. Please only add or change files inside members/$AUTHOR/"
      failed=1 ;;
  esac
  if [ "${status:0:1}" = "D" ]; then
    echo "::error file=$path::Please don't delete files in a pull request. Ask in #ask-anything if you need to remove something."
    failed=1
  fi
done < <(git diff --name-status "$BASE_SHA"..."$HEAD_SHA" 2>/dev/null || git diff --name-status "$BASE_SHA" "$HEAD_SHA")

if [ "$failed" -ne 0 ]; then
  echo ""
  echo "Your folder should be named exactly like your GitHub username: members/$AUTHOR/"
  echo "See members/README.md for the steps. Stuck? Ask in #ask-anything on Discord."
  exit 1
fi

echo "All changes are inside members/$AUTHOR/. Thank you!"
