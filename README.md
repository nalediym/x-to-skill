# x-to-skill

Turn inspiration into Claude Code skills.

Screenshot a tweet. Paste a blog URL. Describe a vague idea. **x-to-skill** distills the concept, scans your projects and existing skills for context, and generates a ready-to-use Claude Code artifact — skill, hook, rule, or agent config.

![demo](demo.gif)

## Optional TweetClaw Evidence

When the inspiration is an X/Twitter post, [TweetClaw](https://github.com/Xquik-dev/tweetclaw)
can supply a public source packet before extraction: canonical URL, public text,
author handle, visible metrics, related replies, capture time, and caveats. Use
that packet as evidence only. **x-to-skill** still decides the artifact type and
generates the skill, hook, rule, or agent config.

## Install

```bash
# One-liner
curl -fsSL https://raw.githubusercontent.com/nalediym/x-to-skill/main/install.sh | bash

# Or manually
git clone https://github.com/nalediym/x-to-skill.git ~/.local/share/x-to-skill
ln -sf ~/.local/share/x-to-skill ~/.claude/skills/x-to-skill
```

## Usage

In Claude Code:

```
/x-to-skill [paste screenshot, URL, or describe an idea]
```

### Examples

| Input | Generated Artifact |
|-------|-------------------|
| Screenshot of Karpathy tweet about LLMs arguing any direction | `/devils-advocate` skill — steelmans the opposite of your argument |
| URL to a blog post about rubber duck debugging prompts | `/rubber-duck` skill — asks you to explain the bug out loud before coding |
| "I want something that reviews my commit messages for clarity" | `/commit-review` hook — runs after every `git commit` |
| "Always use descriptive variable names" | CLAUDE.md rule — appended to your global config |

## How it works

Five phases, two checkpoints:

1. **INGEST** — Accepts screenshots (multimodal), URLs (WebFetch), raw text, or conversations
2. **EXTRACT** — Distills the core concept into a structured brief. *Asks you once to confirm.*
3. **SURVEY** — 3 parallel subagents scan your existing skills, projects (`~/Projects/` + `gh repo list`), and the web for prior art
4. **DESIGN** — Picks the right artifact type (skill/rule/hook/memory) and drafts it. *Shows you the draft.*
5. **INSTALL** — Writes, symlinks, registers in CLAUDE.md, logs the learning

## Artifact types

| Type | When | Where |
|------|------|-------|
| Skill (SKILL.md) | Multi-step workflow or structured process | `~/.opencode/skills/{name}/` |
| CLAUDE.md rule | Simple behavioral rule | `~/.claude/CLAUDE.md` |
| Hook | Automated trigger on tool use | `~/.claude/settings.json` |
| Project rule | Project-scoped convention | `{project}/.claude/CLAUDE.md` |
| Memory | Persistent preference | `~/.claude/projects/.../memory/` |

## Requirements

- [Claude Code](https://claude.ai/code) CLI
- `gh` CLI (optional, for project discovery)
- Works with [gstack](https://github.com/naledi/gstack) if installed (preamble, telemetry, learnings)

## License

MIT
