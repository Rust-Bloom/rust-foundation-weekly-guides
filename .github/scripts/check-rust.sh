#!/usr/bin/env bash
# Compiles the first Rust code block in the member's README.md. The code is compiled only, never run.
set -euo pipefail

case "$ASSOCIATION" in
  OWNER|MEMBER|COLLABORATOR)
    echo "Pull request from the Rust Bloom team. Rust check skipped."
    exit 0 ;;
esac

readme=$(find members -maxdepth 2 -iname README.md -ipath "members/$AUTHOR/*" | head -n 1)
if [ -z "$readme" ]; then
  echo "::error::No README.md found in members/$AUTHOR/. Please name your file README.md"
  exit 1
fi

work=$(mktemp -d)
awk '/^```rust[[:space:]]*$/{inside=1; next} inside && /^```/{exit} inside{print}' "$readme" > "$work/main.rs"

if [ ! -s "$work/main.rs" ]; then
  echo "::error file=$readme::No Rust code found. Paste your code between the lines \`\`\`rust and \`\`\`"
  exit 1
fi

if rustc --edition 2021 --crate-name submission -o "$work/submission" "$work/main.rs" 2> "$work/errors.txt"; then
  echo "Your Rust code compiles. Nice work!"
else
  echo "::error file=$readme::Your Rust code doesn't compile yet. The compiler's message is below. Fix it in your file and commit again, and this check will run again."
  cat "$work/errors.txt"
  exit 1
fi
