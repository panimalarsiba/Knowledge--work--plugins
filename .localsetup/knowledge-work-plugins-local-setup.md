# knowledge-work-plugins — Local Setup Report

Repo: https://github.com/anthropics/knowledge-work-plugins
Date: 2026-12-21
Machine path: /home/pani-malar-siba/Downloads/knowledge-work-plugins

## What this repo is

A collection of Claude Cowork / Claude Code plugins. There is no build step.
Each plugin has:
- `.claude-plugin/plugin.json` — manifest
- `.mcp.json` — connector (tool) config
- `skills/` — domain knowledge
- `commands/` — slash commands

So "local setup" means: install the Claude Code CLI, add the plugin
marketplace, and install the plugins.

## Steps run (in order)

| # | Step | Command | Result |
|---|------|---------|--------|
| 1 | Check tools | `git`, `node`, `python3`, `npm` | present (node v26.15.0) |
| 2 | Clone repo | `git clone --depth 1 https://github.com/anthropics/knowledge-work-plugins.git` | OK, 17 MB |
| 3 | Read setup guide | `README.md` | steps found: add marketplace, install plugin |
| 4 | Validate manifests | python json load on all `plugin.json`, `.mcp.json`, `marketplace.json` | 17 manifests, 0 invalid |
| 5 | Install CLI | `npm install @anthropic-ai/claude-code` in `.localsetup/` | OK, v2.1.353 |
| 6 | Add local path as marketplace | `claude plugin marketplace add <local path>` | FAILED — name reserved for official Anthropic GitHub sources |
| 7 | Add GitHub marketplace | `claude plugin marketplace add anthropics/knowledge-work-plugins` | OK, added to user settings |
| 8 | Install 17 plugins | `claude plugin install <name>@knowledge-work-plugins` | OK, 17/17 installed, scope: user |
| 9 | Verify | `claude plugin list` | 17 enabled |

## Installed plugins

| Plugin | Skills | Commands |
|--------|--------|----------|
| bio-research | 6 | 0 |
| cowork-plugin-management | 2 | 0 |
| customer-support | 5 | 0 |
| data | 10 | 0 |
| design | 7 | 0 |
| engineering | 10 | 0 |
| enterprise-search | 5 | 0 |
| finance | 8 | 0 |
| human-resources | 9 | 0 |
| legal | 9 | 0 |
| marketing | 8 | 0 |
| operations | 9 | 0 |
| pdf-viewer | 1 | 4 |
| product-management | 8 | 1 |
| productivity | 4 | 0 |
| sales | 36 | 0 |
| small-business | 44 | 0 |

Total: 17 plugins, 181 skills, 5 slash commands.

Files are in `~/.claude/plugins/`. Settings are in `~/.claude/settings.json`.

## How to use

The CLI was installed locally, not globally. Run it like this:

```bash
cd /home/pani-malar-siba/Downloads/knowledge-work-plugins/.localsetup
./node_modules/.bin/claude
```

Then log in with `/login`. After login, the plugins are active and the
slash commands work, e.g. `/data:write-query`, `/pdf-viewer:...`.

To make `claude` available everywhere, run this once:

```bash
npm install -g @anthropic-ai/claude-code
```

## Connectors (MCP tools)

Plugins that need external tools (Slack, HubSpot, Snowflake, ...) read their
config from each plugin's `.mcp.json`. These need your own accounts and API
keys. None were configured in this run.

## Notes

- `partner-built/` has no manifest of its own. It holds third-party plugins
  (Noibu, Render, Vanguard, GovTribe, ...) that the marketplace pulls from
  their own GitHub repos. Not installed.
- A full re-run script is at `knowledge-work-plugins-localsetup.sh`.
- A zip copy of the repo is at `knowledge-work-plugins.zip`.
- Checked: manifests valid, all 17 plugins install and show as enabled.
  Not checked: running a plugin inside a logged-in Claude session.
