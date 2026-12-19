#!/usr/bin/env sh
# Keystone skill installer, v3.6.9.0
# Installs SKILL.md and PROTOCOL.md into ~/.claude/skills/keystone
# Override the target with KEYSTONE_DIR, the source with KEYSTONE_SRC.
set -eu
REPO="jkelvin-com/keystone"
SRC="${KEYSTONE_SRC:-https://raw.githubusercontent.com/$REPO/main}"
DIR="${KEYSTONE_DIR:-$HOME/.claude/skills/keystone}"
mkdir -p "$DIR"
for f in SKILL.md PROTOCOL.md; do
  curl -fsSL "$SRC/$f" -o "$DIR/$f"
done
echo "Keystone v3.6.9.0 installed in $DIR"
echo "Restart your agent, then type /keystone in any session."
