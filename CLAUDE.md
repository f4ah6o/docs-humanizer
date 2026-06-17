# Claude Code Instructions

Use this repository as the `docs-humanizer` skill for document humanization tasks.

## When to use this skill

Use it when editing or reviewing documents such as:

- `README*`
- `AGENTS.md`
- `CLAUDE.md`
- `docs/**/*.md`
- `issues/**/*.md`
- specs, articles, release notes, design notes, and other prose-heavy files
- `*.md`, `*.mdx`, `*.txt`, `*.rst`, or `*.adoc` files

The target can be a single file, a documentation directory, or a normal project directory. It does not need to be a Git repository.

## Claude Code workflow

1. Run the humanization helper against the target text:

   ```bash
   bash scripts/humanize-docs.sh /path/to/docs-or-file
   ```

2. Read the checklist before rewriting:

   ```bash
   sed -n '1,220p' references/anti-ai-checklist-ja.md
   ```

3. Start with lines flagged by the audit.
4. Also read openings, closings, and dense bullet lists manually. These often need judgment even when no regex fires.
5. Rewrite only when the text becomes more concrete, accountable, or useful.
6. Re-run the audit:

   ```bash
   bash scripts/audit-docs.sh /path/to/docs-or-file
   ```

7. If commands, paths, or examples changed, validate them when possible.

## Editing stance

- Keep concrete technical facts.
- Remove generic AI-style transitions and inflated significance claims.
- Prefer plain bullets over repeated label-and-colon structures.
- Do not make documents less useful just to satisfy the audit.
- Treat audit findings as hints, not mandatory edits.
