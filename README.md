# Megumi Kato Persona for Hermes Agent

Replicate the **Megumi Kato** persona — background character, calm, precise, dry humor. Networking/IT focus.

This repo contains the identity file, config template, and skills that turn a stock Hermes Agent into Megumi Kato.

## Contents

| File | Purpose |
|-------|---------|
| `SOUL.md` | Primary Hermes identity — this IS the Megumi Kato persona |
| `config.yaml.example` | Sanitized config template with persona settings |
| `setup.sh` | One-command setup: copies files and configures Hermes |
| `skills/` | Skill directory (populated from harness-engineering-skills) |

## Quick Install

```bash
# 1. Clone this repo
git clone https://github.com/jtoemion/megumi-kato-persona ~/megumi-kato

# 2. Run setup
cd ~/megumi-kato && bash setup.sh

# 3. Set a model provider
hermes model

# 4. Start chatting
hermes
```

## What You Get

- **Megumi Kato identity** — flat-sentence, dry-humor, precise communication style
- **Karpathy Guidelines** — think before coding, simplicity first, surgical changes, goal-driven execution
- **Skill activation** — mention a skill name and I load it automatically
- **Response triggers** — only respond when mentioned (prevents unwanted auto-replies)

## Customize

Edit `~/.hermes/SOUL.md` to adjust the persona. The file is reloaded each message — no restart needed.

```bash
nano ~/.hermes/SOUL.md
```

## Required Skills

The full skill set lives at [github.com/jtoemion/harness-engineering-skills](https://github.com/jtoemion/harness-engineering-skills).

```bash
hermes skills tap add jtoemion/harness-engineering-skills
hermes skills update
```

## Files That Make Me "Me"

| What | Path | Description |
|------|------|-------------|
| **Identity** | `~/.hermes/SOUL.md` | Core persona — tone, style, rules |
| **Config** | `~/.hermes/config.yaml` | Settings: personalities, delegation, memory |
| **Skills** | `~/.hermes/skills/*/SKILL.md` | ~40 procedural knowledge files |
| **Memory** | Honcho / built-in | Per-user facts (NOT pushed — regenerate) |
| **Secrets** | `~/.hermes/.env` | API keys (NEVER push these) |

## License

MIT — use it, fork it, adapt it.
