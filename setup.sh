#!/bin/sh
# Deploy shared agent skills and selected user config from this repository.
# macOS and Linux (POSIX sh). Existing target config files are replaced.
set -eu

REPO="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
AGENTS="$HOME/.agents"
OC="$HOME/.config/opencode"
PI="$HOME/.pi/agent"
CLAUDE="$HOME/.claude"
CODEX="$HOME/.codex"
TE_REPO="$HOME/.tokeneconomizer-repo"

echo "source   $REPO"
echo "agents   $AGENTS"
echo "opencode $OC"
echo "pi       $PI"
echo "claude   $CLAUDE"
echo "codex    $CODEX"
echo

# 1. Skills (source of truth: repo skills/) -> ~/.agents/skills
#    ~/.agents/skills is the shared global skills directory for OpenCode.
mkdir -p "$AGENTS/skills"
cp -R "$REPO/skills/." "$AGENTS/skills/"

# 2. Shared rules and skills -> the global directories used by each agent.
mkdir -p "$AGENTS/rules" "$PI/skills" "$CLAUDE/skills" "$CODEX/skills"
cp "$REPO/global/coding-agents.md" "$AGENTS/rules/coding-agents.md"
cp -R "$REPO/skills/." "$PI/skills/"
cp -R "$REPO/skills/." "$CLAUDE/skills/"
cp -R "$REPO/skills/." "$CODEX/skills/"
cp "$REPO/global/coding-agents.md" "$PI/AGENTS.md"
cp "$REPO/global/coding-agents.md" "$CLAUDE/CLAUDE.md"
cp "$REPO/global/coding-agents.md" "$CODEX/AGENTS.md"

# 3. Commands -> ~/.agents/commands
mkdir -p "$AGENTS/commands"
cp -R "$REPO/agents-commands/." "$AGENTS/commands/"

# 4. Restore Pi settings and user extensions.
mkdir -p "$PI/extensions"
cp "$REPO/pi/settings.json" "$PI/settings.json"
cp -R "$REPO/pi/extensions/." "$PI/extensions/"

# 5. Restore Claude Code settings. Credentials and plugin downloads are not copied.
mkdir -p "$CLAUDE"
cp "$REPO/claude/settings.json" "$CLAUDE/settings.json"

# 6. If the repo is NOT already the live ~/.config/opencode, deploy config there.
#    (On the machine where the repo IS ~/.config/opencode this is a no-op.)
if [ "$REPO" != "$OC" ]; then
  mkdir -p "$OC/plugins"
  for f in opencode.json cli.json; do
    [ -f "$REPO/$f" ] && cp "$REPO/$f" "$OC/$f"
  done
  if [ -d "$REPO/plugins" ]; then cp -R "$REPO/plugins/." "$OC/plugins/"; fi
fi

# 7. TokenEconomizer plugin (experimental opencode integration).
#    The clone must live on disk: the plugin resolves ../scripts relative to itself.
#    The `te` wrapper is the CLI the status/config commands run from a terminal.
#    Nothing here needs API keys: TE_* env vars and config live per-repo after first run.
if [ ! -d "$TE_REPO/.git" ]; then
  echo "cloning TokenEconomizer..."
  git clone --depth 1 https://github.com/microsoft/TokenEconomizer.git "$TE_REPO"
fi
mkdir -p "$OC/plugins" "$HOME/.tokeneconomizer/bin"
ln -sf "$TE_REPO/plugin/opencode/tokeneconomizer.ts" "$OC/plugins/tokeneconomizer.ts"
printf '#!/bin/sh\nexec sh %s/plugin/scripts/te "$@"\n' "$TE_REPO" > "$HOME/.tokeneconomizer/bin/te"
chmod +x "$HOME/.tokeneconomizer/bin/te"

# 8. Verify
echo
echo "ok: $(find "$AGENTS/skills" -name SKILL.md | wc -l | tr -d ' ') skills deployed"
echo "ok: commands deployed"
echo "ok: shared rules and skills deployed to Pi, Claude Code, and Codex"
echo "ok: Pi extensions/settings and Claude Code settings deployed"
[ -L "$OC/plugins/tokeneconomizer.ts" ] && echo "ok: tokeneconomizer plugin linked"
[ -x "$HOME/.tokeneconomizer/bin/te" ] && echo "ok: te CLI at ~/.tokeneconomizer/bin/te"
echo
echo "Next: start opencode; run 'te --host opencode status' from any repo to see it."
