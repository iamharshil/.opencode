# Pi configuration

`settings.json` contains portable preferences only: the default provider/model, selected theme, and externally hosted Pi packages. It intentionally omits Pi's device ID, auth, and the local TokenEconomizer checkout path.

`extensions/` contains user extensions:

- `exit-aliases.ts`: adds `/q` and `/exit` as clean shutdown commands.
- `minimal-footer.ts`: shows project, branch, model, and context usage in the TUI footer.
- `superset-hooks.ts`: forwards lifecycle events to Superset when running in a Superset terminal; otherwise it does nothing.

The setup script installs settings and extensions into `~/.pi/agent/`. It does not restore Pi MCP definitions or credentials. Reconfigure MCP servers and authenticate separately on each machine. If using TokenEconomizer with Pi, install/configure its package separately; the setup script links only its OpenCode integration.
