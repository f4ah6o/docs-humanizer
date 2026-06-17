# docs-humanizer

`docs-humanizer` is a standalone agent skill for humanizing technical documents. It was extracted from `f4ah6o/moonrepo/.agents/skills/docs-humanizer`, but the core workflow no longer assumes a particular repository layout, Git worktree, or project manager.

The skill focuses on Japanese technical documentation. Its audit script catches common generic-AI writing signals such as em dashes, chatbot residue, mechanical bold labels, inflated significance claims, repeated transition words, vague sourcing, and templated openings or closings.

## Core idea

Humanization is an editorial pass, not a repository operation.

Use the script output as triage, then rewrite only when the text becomes more concrete, accountable, or useful. Do not rewrite intentional examples or necessary terminology just to make the audit quiet.

## What it can scan

- A single document file
- A directory of documents
- Any normal project directory, whether or not it is a Git repository

Supported document extensions are `*.md`, `*.mdx`, `*.txt`, `*.rst`, and `*.adoc`. Common generated or dependency directories such as `.git/`, `node_modules/`, `dist/`, `coverage/`, `target/`, `_build/`, and `vendor/` are skipped.

## Requirements

- `bash`
- `find`
- `grep`, `awk`, `wc`, `tr` from a standard POSIX-like userland

`git`, `rg`, and `jq` are not required.

## Quick start

Audit the current directory:

```bash
bash scripts/audit-docs.sh
```

Audit one file:

```bash
bash scripts/audit-docs.sh README.md
```

Audit a documentation directory:

```bash
bash scripts/audit-docs.sh docs/
```

Print the full humanization workflow for a target path:

```bash
bash scripts/humanize-docs.sh docs/
```

`humanize-docs.sh` runs the audit, points to the checklist, and prints the editing loop to follow in an agent or manual review session.

## Install via GitHub CLI

```bash
gh skill install f4ah6o/docs-humanizer docs-humanizer
```

The skill is published under `skills/docs-humanizer/SKILL.md`, which matches the `skills/*/SKILL.md` discovery pattern.

## Install for Codex

Copy this repository into a Codex skills directory, for example:

```bash
mkdir -p ~/.codex/skills
cp -R /path/to/docs-humanizer ~/.codex/skills/docs-humanizer
```

Then ask Codex to use the `docs-humanizer` skill when editing documents.

## Install for Claude Code

Claude Code can use this repository as a skill directory because the root contains `SKILL.md`.

One local-user install pattern is:

```bash
mkdir -p ~/.claude/skills
cp -R /path/to/docs-humanizer ~/.claude/skills/docs-humanizer
```

If your team keeps project-local Claude instructions, copy or reference the workflow from `CLAUDE.md` so Claude Code knows when to invoke the skill.

## Repository layout

```text
.
├── CLAUDE.md
├── README.md
├── SKILL.md
├── skills/
│   └── docs-humanizer/
│       └── SKILL.md
├── references/
│   └── anti-ai-checklist-ja.md
└── scripts/
    ├── audit-docs.sh
    ├── docs-workflow.sh
    └── humanize-docs.sh
```

`docs-workflow.sh` remains as a compatibility wrapper. Prefer `humanize-docs.sh` for new usage.

## Typical review loop

1. Run `bash scripts/audit-docs.sh <file-or-directory>`.
2. Read `references/anti-ai-checklist-ja.md`.
3. Edit the flagged lines first.
4. Read openings, closings, and dense bullet lists manually even when the audit is quiet.
5. Re-run the audit until remaining findings are intentional examples, necessary terminology, or acceptable style choices.
6. Validate any changed commands, paths, or examples when the document contains executable instructions.
