#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
skill_root="$(cd -- "$script_dir/.." && pwd)"

usage() {
  cat <<'USAGE' >&2
Usage:
  humanize-docs.sh [file_or_directory]

Example:
  bash scripts/humanize-docs.sh
  bash scripts/humanize-docs.sh README.md
  bash scripts/humanize-docs.sh docs/
USAGE
}

if [[ $# -gt 1 ]]; then
  usage
  exit 1
fi

target_path="${1:-.}"
[[ -e "$target_path" ]] || {
  echo "path not found: $target_path" >&2
  exit 1
}

echo "document audit:"
bash "$script_dir/audit-docs.sh" "$target_path" || true

echo ""
cat <<EOF
Humanization workflow:
  1. Read the checklist:
     $skill_root/references/anti-ai-checklist-ja.md

  2. Edit documents under or at:
     $target_path

  3. Start with lines flagged above. Then read the opening, closing, and dense bullet lists even when the audit is quiet.

  4. Rewrite only when the text becomes more concrete, accountable, or easier to maintain.

  5. Re-run the audit:
     bash "$script_dir/audit-docs.sh" "$target_path"

  6. Stop when remaining findings are intentional examples, necessary terminology, or acceptable style choices.

EOF
