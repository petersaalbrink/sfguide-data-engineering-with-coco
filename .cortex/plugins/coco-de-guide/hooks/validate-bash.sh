#!/bin/bash
# validate-bash.sh — PreToolUse hook for the bash tool.
# Blocks dbt commands that target production (--target prod / --target=prod / -t prod).
INPUT=$(cat)

if echo "$INPUT" | grep -Eq '\bdbt\b' &&
   echo "$INPUT" | grep -Eq '(--target[= ]+|-t +)["'\'']?prod\b'; then
  echo "Blocked: direct production dbt runs (--target prod) are not allowed. Deploy to production through the CI/CD pipeline instead." >&2
  exit 2
fi

exit 0
