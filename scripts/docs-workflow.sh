#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

cat >&2 <<'NOTICE'
docs-workflow.sh is kept as a compatibility wrapper.
Prefer: bash scripts/humanize-docs.sh [file_or_directory]
NOTICE

exec "$script_dir/humanize-docs.sh" "$@"
