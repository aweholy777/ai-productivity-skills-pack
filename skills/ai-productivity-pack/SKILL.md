---
name: ai-productivity-pack
description: Curated installer and usage guide for 8 AI productivity Skills across Claude Code, Codex, OpenClaw and compatible agents. Use when the user asks to install, package, share, recommend, verify, or choose Skills for productivity workflows such as skill discovery, custom skill creation, official Anthropic tools, browser automation, structured brainstorming, UI/UX design, Chinese writing humanization, or PowerPoint generation.
---

# AI Productivity Pack

Use this skill as the routing and installation guide for a curated productivity bundle. The canonical machine-readable list is `../../skills-pack.json`.

## Install

Prefer the repo scripts when available:

```powershell
.\install.ps1 -Agent claude-code
.\install.ps1 -Agent codex
.\install.ps1 -Agent openclaw
```

For macOS or Linux:

```bash
./install.sh claude-code
```

If installing one item manually, use:

```bash
npx skills add <repo> --skill <skill-name> --agent <agent> -g -y
```

Omit `--skill` when the source repo itself is the intended install target.

## Skill Selection

- Use `find-skills` when the user wants to discover whether a Skill exists.
- Use `skill-creator` when the user wants to create or update a reusable custom Skill.
- Use `anthropics/skills` when the user needs broad official document, spreadsheet, PDF, review, or writing utilities.
- Use `agent-browser` when the task needs a real browser: clicking, typing, screenshots, scraping, dynamic page inspection, or UI testing.
- Use `superpowers` when the user is brainstorming and the problem is still unclear.
- Use `ui-ux-pro-max` when the user asks for app/site UI or UX direction.
- Use `humanizer-zh` when the user wants Chinese copy to sound more natural, warmer, or less AI-like.
- Use `pptx-generator` when the user wants a PowerPoint deck, slide outline, chart-heavy report, or presentation artifact.

## Safety

Before installing third-party Skills, check the source repo, inspect `SKILL.md`, and watch for scripts that request broad local permissions. Explain that this pack curates install sources but does not relicense or audit the third-party code.

## Verification

On Windows, run:

```powershell
.\verify.ps1 -Agent claude-code
```

If the agent has its own skill listing command, prefer that command for final verification.
