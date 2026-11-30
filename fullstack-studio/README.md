# fullstack-studio

One agent skill that covers the whole build: engineering, backend architecture
on Vercel, landing pages, Figma, UI polish, protected deployments, and
headless browser work.

## Layout

```
fullstack-studio/
├── SKILL.md          # router + core rules (read first)
├── NOTICE.md         # trademark and inspiration notes
└── references/
    ├── landing-page-design.md
    ├── figma-designer.md
    ├── ui-design.md
    ├── backend-vercel.md
    ├── protected-deployments.md
    ├── obscura.md
    └── (+13 more: code-review, debug, testing-strategy, system-design,
         ai-sdk, auth, vercel-functions, vercel-storage, queues, workflow,
         deployments-cicd, env-vars, vercel-cli)
```

## Install

Copy the `fullstack-studio` folder into your agent's skills directory
(AmarCode or Claude Code: `~/.agents/skills/` or `~/.claude/skills/`), or
upload the packaged `.skill` archive from `dist/` in your client's skill
settings.

## Optional tools it uses when connected

Context7, Supabase MCP, Figma MCP, Playwright MCP, Vercel CLI, Obscura.
If a tool is missing, the skill says so and continues.
