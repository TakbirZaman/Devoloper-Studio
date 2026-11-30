# laravel-studio

One Claude skill for senior Laravel work: architecture, Eloquent, APIs, auth, queues, Livewire and Inertia, Pest, security, performance, deploy, review, debug.

## Layout

```
laravel-studio/
├── SKILL.md        # router + core rules (Claude reads this first)
├── NOTICE.md
├── scripts/check.sh # pint + phpstan + tests + audit gate
└── references/     # 20 focused guides + scripts/check.sh
```

## Install

Drop the `laravel-studio` folder into your agent's skills directory
(AmarCode or Claude Code: `~/.agents/skills/` or `~/.claude/skills/`), or
upload the packaged `.skill` archive from `dist/` in your client's skill
settings.

## Optional tools it uses when connected

Laravel Boost MCP, Context7, Playwright MCP, a local shell for `artisan`, `pint`, `phpstan`, `pest`. If a tool is missing, the skill says so and continues.
