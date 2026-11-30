# python-studio

One Claude skill for senior Python work: FastAPI, Django, SQLAlchemy, async, pytest, jobs, security, deploy, data and LLM integration, review, debug.

## Layout

```
python-studio/
├── SKILL.md        # router + core rules (Claude reads this first)
├── NOTICE.md
├── scripts/check.sh # ruff + types + pytest gate
└── references/     # 21 focused guides + scripts/check.sh
```

## Install

Drop the `python-studio` folder into your agent's skills directory
(AmarCode or Claude Code: `~/.agents/skills/` or `~/.claude/skills/`), or
upload the packaged `.skill` archive from `dist/` in your client's skill
settings.

## Optional tools it uses when connected

Context7, Playwright MCP, a local shell for `uv`, `ruff`, `mypy`, `pytest`. If a tool is missing, the skill says so and continues.
