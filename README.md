# Keystone

Version v3.6.9.0

Keystone is an agent skill that organizes your work session into one project folder, with a handoff that any agent can resume from. Type `/keystone` at any point, even halfway through a task, and the agent:

1. Works out which project the session is about.
2. Finds or creates its folder, `Workings/<Project>/` (or wherever `KEYSTONE_ROOT` points).
3. Moves the session's files in and updates `_handoff/`: `STATUS.md` (task board), `HANDOFF.md` (resume point), `LOG.md` (append-only action log) and `sessions/` (a log of this conversation).
4. Keeps following the folder protocol for the rest of the session, so a different account, model or tool can carry on with zero chat history.

## Install (one line)

```sh
curl -fsSL https://raw.githubusercontent.com/jkelvin-com/keystone/main/install.sh | sh
```

This puts the skill in `~/.claude/skills/keystone`. Restart Claude Code and type `/keystone`.

Other agents: set `KEYSTONE_DIR` to that agent's skills folder before the command, for example:

```sh
curl -fsSL https://raw.githubusercontent.com/jkelvin-com/keystone/main/install.sh | KEYSTONE_DIR=~/.myagent/skills/keystone sh
```

Or clone it:

```sh
git clone --depth 1 https://github.com/jkelvin-com/keystone ~/.claude/skills/keystone
```

## Settings

1. `KEYSTONE_ROOT`: where project folders live. Default `Workings/` in the current workspace.

## Files

1. `SKILL.md`: the skill the agent loads.
2. `PROTOCOL.md`: the full folder protocol, copied into each project's `_handoff/`.
3. `install.sh`: the one-line installer.

## License

MIT
