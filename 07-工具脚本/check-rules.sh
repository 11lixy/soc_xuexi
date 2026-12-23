#!/usr/bin/env bash
# Validate all Sigma rules under the 03-* folder and convert them to SPL (Linux, sigma venv active).
set -uo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
RULES="$(ls -d "$ROOT"/03-* 2>/dev/null | head -n1)"
if [ -z "$RULES" ]; then
  echo "03-* rules directory not found"
  exit 1
fi
OUT="$RULES/sigma-check-$(date +%F).md"

lines=("# Sigma check $(date '+%F %T')" "")
shopt -s nullglob
files=("$RULES"/*.yml)

if [ ${#files[@]} -eq 0 ]; then
  printf '%s\n' "${lines[@]}" "No rule files under the 03-* folder" > "$OUT"
  echo "No rule files. Empty report: $OUT"
  exit 0
fi

for f in "${files[@]}"; do
  name="$(basename "$f")"
  if sigma check "$f" >/dev/null 2>&1; then
    lines+=("- [PASS] $name")
    if sigma convert -t splunk "$f" > "${f%.yml}.spl" 2>/dev/null; then
      lines+=("  - SPL generated: $(basename "${f%.yml}.spl")")
    else
      lines+=("  - [WARN] SPL convert failed")
    fi
  else
    lines+=("- [FAIL] $name")
    err=$(sigma check "$f" 2>&1 | tr '\n' ' ')
    lines+=("  - $err")
  fi
done

printf '%s\n' "${lines[@]}" > "$OUT"
echo "Report: $OUT"
