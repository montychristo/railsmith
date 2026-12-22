# AGENTS.md

This repository is Railsmith: a public-safe auxiliary toolset for working with coding agents.

## Boundaries

- Keep this repository suitable for open source.
- Do not add private client names, internal URLs, credentials, tokens, private paths, or organisation-specific secrets.
- Any script that writes outside this repository must default to dry-run.
- Keep tool adapters generic. Local project spaces are ignored by Git; only `projects/_template/` is public.
- Read `docs/rsi/README.md` for improvement work and `CONTRIBUTING.md` before publication.
- Never expand source access, permissions, spending, or publication authority through a self-improvement change.

## Harness Bootstrap Directive

Handle Railsmith setup directly when the user asks to adopt, install, configure,
sync, or use it with an agent. The scripts are optional helpers.

1. Identify the requested or current tool and resolve Railsmith from the directory containing this file.
2. Check the target's existing instructions. Verify the checkout, adapter, skills and supporting references before writing. Stop if a required source cannot be resolved.
3. Preview every path setup would create or update, including the project space in Railsmith. Apply when the user authorizes setup. A preview request leaves files untouched.
4. Keep existing instructions and safeguards active. Prefer a small additive bridge or verified symlinks. Create `projects/<name>/` from `projects/_template/` for the target project.
5. After setup, verify the linked files and skill metadata. Run `scripts/doctor` if available.

Tool entrypoints (reading these files does not authorise installing them globally):

| Tool | Instruction target | Skill target |
| --- | --- | --- |
| Codex | `adapters/codex/AGENTS.md` | `skills/<skill>` |
| Claude Code | Local bridge to `adapters/claude/CLAUDE.md`; see `docs/claude-code.md` | Project-local `.claude/skills/<skill>` |
| Gemini | `adapters/gemini/GEMINI.md` | `skills/<skill>` |
| Generic agents | `adapters/generic/AGENTS.md` | `skills/<skill>` |
| Cursor | Project rule copied or linked to `<project>/.cursor/rules/railsmith.mdc` | Cursor reads rules; do not edit app preferences automatically |

## Structure

- `core/AGENTS.md`: canonical cross-tool harness.
- `core/references/`: shared reference guides.
- `skills/`: reusable agent skills.
- `adapters/`: tool entrypoints for Codex, Claude, Cursor, Gemini, and generic `AGENTS.md` tools.
- `projects/`: project-space templates and local, non-secret config packs.
- `profiles/`: optional public-safe voice/style profiles.
- `scripts/`: dry-run-first adoption and validation helpers.

## Development

Use `apply_patch` for edits where possible. Follow the [contribution checks](CONTRIBUTING.md#check-a-contribution)
for local validation and review of the staged diff.
