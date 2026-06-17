---
name: docs-humanizer
description: Humanize technical documents with a Japanese anti-AI-writing checklist and a mechanical triage audit. Use when editing README, AGENTS, CLAUDE, docs, issues, specs, articles, or other prose-heavy project documents.
---

# Docs Humanizer

## When To Use

Use this skill when you want documents to read like deliberate human-written technical documentation instead of generic LLM output.

Typical targets:

- `README.md`, `README.mbt.md`
- `AGENTS.md`, `CLAUDE.md`
- `docs/**/*.md`
- `issues/**/*.md`
- specs, articles, release notes, design notes, and other prose-heavy files
- any `.md`, `.mdx`, `.txt`, `.rst`, or `.adoc` file

## Preconditions

- Run from this standalone `docs-humanizer` directory, or from an installed skill copy.
- Pass any document file or directory. The target does not need to be a Git repository or worktree.
- Commands available: `bash`, `find`, `grep`, `awk`, `wc`, and `tr`.

## Primary Commands

Mechanical audit:

```bash
bash scripts/audit-docs.sh <file-or-directory>
```

Humanization workflow helper:

```bash
bash scripts/humanize-docs.sh <file-or-directory>
```

## Workflow

1. Run the mechanical audit first. Treat it as a triage pass, not as the final judge.
2. Read `references/anti-ai-checklist-ja.md` before rewriting.
3. Start with flagged lines, especially chatbot residue, templated openings or closings, vague sourcing, inflated significance claims, and mechanical bold labels.
4. Manually review openings, endings, and dense bullet lists even when the audit reports nothing.
5. Rewrite only when the text becomes more concrete, accountable, or easier to maintain.
6. Re-run the audit until remaining matches are intentional examples, necessary terminology, or acceptable style choices.
7. If you change commands, examples, paths, or process docs, validate them where possible.

## Claude Code Notes

- This standalone repository is Claude Code friendly: `SKILL.md` is at the repository root and `CLAUDE.md` contains invocation guidance.
- In Claude Code, run `bash scripts/humanize-docs.sh <file-or-directory>` to start with the audit and workflow reminder.
- Do not treat every audit finding as a required rewrite; keep intentional terminology and technically necessary uncertainty.

## Editing Rules

- Prefer direct statements over inflated significance.
- Prefer simple predicates over roundabout copula-avoidance phrases.
- Keep bullets plain unless the distinction is meaningful enough to deserve a true subsection.
- Delete filler transitions such as repeated `さらに` / `加えて` when the sentence already flows.
- Replace vague claims with concrete facts, file paths, commands, dates, or observed behavior.
- Introduce a small amount of authorial judgment where it clarifies tradeoffs, but do not add fluff.

## Reference

- Read `references/anti-ai-checklist-ja.md` before rewriting.
- The checklist is derived from the Zenn article below and the humanizer projects it references:
  - <https://zenn.dev/m0370/articles/205c9340a418c3>
  - <https://github.com/blader/humanizer>
  - <https://github.com/matsuikentaro1/humanizer_academic>

## Validate After Apply

```bash
bash scripts/audit-docs.sh <file-or-directory>
```

Expected: obvious mechanical findings are reduced, remaining findings are intentional, and the edited documents read as specific technical writing rather than generic AI prose.
