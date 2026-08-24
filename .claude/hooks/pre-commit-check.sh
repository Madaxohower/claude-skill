#!/usr/bin/env bash
INPUT=$(cat)
CMD=$(echo "$INPUT" | grep -o '"command"[[:space:]]*:[[:space:]]*"[^"]*"' | sed 's/.*"command"[[:space:]]*:[[:space:]]*"//;s/"$//')

if [[ "$CMD" != *"git commit"* ]]; then
  exit 0
fi

echo "pre-commit-check: running tests before allowing commit..." >&2

TEST_CMD="echo 'TODO: wire up your real test command here'"

if ! eval "$TEST_CMD"; then
  echo "pre-commit-check: tests failed — commit blocked." >&2
  exit 2   # exit code 2 = block the tool call
fi

exit 0