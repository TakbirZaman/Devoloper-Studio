# Devoloper Studio Skills

A collection of packaged agent skills for senior-level engineering work:

| Skill | Focus |
|---|---|
| [`fullstack-studio/`](fullstack-studio/) | End-to-end web product shipping — React, Next.js, TypeScript, Node, Postgres, Supabase, auth, Vercel backend architecture (Functions, Queues, Workflow, storage), landing page design, Figma, UI polish (unslop), code review, debugging |
| [`laravel-studio/`](laravel-studio/) | Senior Laravel engineering — Eloquent, API design, Sanctum auth, queues & Horizon, Livewire, Inertia, Filament, Cashier payments, multi-tenancy, Pest testing, Forge deployment |
| [`python-studio/`](python-studio/) | Senior Python engineering — FastAPI, Flask, Django, SQLAlchemy 2.0, Pydantic v2, pytest, Celery, async, security, packaging with uv/ruff, AI agents & LLM integration |

Each skill is a self-contained folder with a `SKILL.md` router, focused `references/` guides, and (where applicable) a `scripts/check.sh` quality gate.

Pre-built archives (`.skill` zips) are available in [`dist/`](dist/).

## Install

**Option A — folder:** copy a skill folder into your agent's skills directory:

- Claude Code: `~/.claude/skills/<skill-name>/`
- Agents standard: `~/.agents/skills/<skill-name>/`

**Option B — archive:** grab the `.skill` zip from `dist/` and upload/install it through your client's skill settings.

## Repository layout

```
fullstack-studio/     # source (SKILL.md + references/)
laravel-studio/
python-studio/
dist/                 # packaged .skill zips
```

## Legal & credits

All three skills are **original work** written for this repository — see each
skill's `NOTICE.md`. No third-party skill text is bundled. Reference guides
describe publicly documented behavior of the platforms and libraries they
name; platform and library names belong to their respective owners. Product,
library, and service names do not imply endorsement. Platform limits and
features change — verify against current official documentation.

Topic selection in `fullstack-studio` was informed by publicly available
material from the **Vercel plugin skills** (`create-a-backend`,
`access-protected-vercel-deployment`, and the Vercel platform skill docs for
Functions, Storage, Queues, Workflow, env vars, CLI, and CI/CD), an
**engineering plugin skill set** (code review, debug, testing strategy,
system design), and the **"unslopping" series by Damir Sokolovsky
(@heydamir)**. All prose is our own; none of their text is included.
Thank you to these authors for publishing their knowledge.

Licensed under the [MIT License](LICENSE).
