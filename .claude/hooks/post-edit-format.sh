#!/usr/bin/env bash
INPUT=$(cat)
FILE=$(echo "$INPUT" | grep -o '"file_path"[[:space:]]*:[[:space:]]*"[^"]*"' | sed 's/.*"file_path"[[:space:]]*:[[:space:]]*"//;s/"$//')

if [[ -z "$FILE" ]]; then
  exit 0
fi

echo "post-edit-format: formatting $FILE" >&2

case "$FILE" in
  *.cs)
    # dotnet format "$FILE"
    ;;
  *.py)
    # black "$FILE"
    ;;
  *.js|*.ts|*.jsx|*.tsx)
    # npx prettier --write "$FILE"
    ;;
esac

exit 0