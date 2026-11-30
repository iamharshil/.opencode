# Agent setup

Personal OpenCode and Pi setup with shared skills, plus selected Claude Code and Codex instructions. Clone this repository into OpenCode's config directory so OpenCode can load its agents and commands directly from the checkout.

## Restore

```sh
git clone https://github.com/iamharshil/.opencode.git ~/.config/opencode
sh ~/.config/opencode/setup.sh
```

To update an existing install:

```sh
git -C ~/.config/opencode pull
sh ~/.config/opencode/setup.sh
```

`setup.sh` copies skills and shared rules into the global directories for OpenCode, Pi, Claude Code, and Codex; installs Pi settings/extensions and Claude Code settings; and links the TokenEconomizer OpenCode plugin. The OpenCode agent and commands are loaded from the checkout itself.

## Repository contents

- `skills/`: shared skills and their references/assets; this is the source of truth.
- `global/coding-agents.md`: shared rules installed as each agent's global instruction file.
- `agents/`, `commands/`, `agents-commands/`: OpenCode agent and command definitions.
- `opencode.json`, `cli.json`: OpenCode settings.
- `pi/`: Pi preferences and custom extensions.
- `claude/settings.json`: Claude Code hooks and enabled marketplace/plugin configuration.
- `setup.sh`: installer for a new or existing machine.

## Important limits

- The installer **replaces matching settings and instruction files**. Back up local edits before running it on an existing machine. It does not remove stale destination skills or files.
- Authentication, API keys, OAuth sessions, histories, caches, and machine-specific state are not backed up. Sign in again and configure required environment variables after restoring.
- MCP definitions with machine-local executable paths are not installed. Reconfigure those servers on each machine; never copy auth files into this repository.
- Pi settings omit the device ID and local TokenEconomizer package entry. The installer links TokenEconomizer for OpenCode; configure its Pi package separately if you use it there.
- Codex's machine-specific `config.toml` and Claude plugin downloads are not restored. The Claude settings record enabled plugins/marketplaces; install and authenticate those plugins separately.
- Skills are copied, not linked. Edit `skills/` here, then rerun the installer to deploy changes.

Never commit credentials, auth files, session data, or machine-specific state.
