# CLAUDE.md

Marketing site for ReplyOmat (replyomat.ai). The product itself lives in the sibling repo
`Discrete-Turtle/reply-omat`; this repo is only the landing page.

## Stack and commands

Astro 5 + Tailwind v4 + shadcn (React islands), built to `dist/` and served as static assets by a
Cloudflare Worker (`wrangler.jsonc`). Bun is the package manager (`bun.lock`).

```bash
bun install
bun run dev       # astro dev
bun run build     # astro build into dist/
bun run preview
```

`docs/design-handoff/` is the design reference for the clay redesign; match it when changing a
section.

## Commits and hooks

Conventional Commits (`commitlint.config.cjs`). Allowed types:
`feat fix perf docs chore ci refactor test build revert style`. The subject starts lowercase, so
lead with a verb, never an acronym (`feat: add CTA band`, not `feat: CTA band`).

Enable the repo hooks once per clone: `git config core.hooksPath .githooks`. `commit-msg` runs
commitlint, `pre-commit` rejects an em-dash on any added line (brand voice) and checks the
vendored skills, `pre-push` blocks direct pushes to `main`.

## Agent skills

Skills are vendored in `.claude/skills/`, pinned in `skills-lock.json` (mattpocock, Emil Kowalski
design and motion, shadcn). `code-review` is renamed to `two-axis-review` so the built-in
`/code-review` cannot shadow it; after any `npx skills add` or `update`, run
`scripts/patch-vendored-skills.sh`. Start with `/ask-matt` to pick a flow.

### Issue tracker

GitHub Issues on `Discrete-Turtle/reply-omat-landing-page`, via the `gh` CLI. See `docs/agents/issue-tracker.md`.

### Triage labels

Default vocabulary: `needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: root `GLOSSARY.md` + `docs/adr/` (created lazily). Product terms come from the
`reply-omat` repo's `GLOSSARY.md`. See `docs/agents/domain.md`.

### Subagent models

Pass `model` on every Agent call, the cheapest tier that does the job: `haiku` for finding,
reading and mechanical edits, `sonnet` for well-scoped implementation and tests (the default),
`opus` for unknown-cause debugging, design and judgement-heavy reviews.
