# Keystone

Version v3.6.9.2

Keystone is an agent skill that keeps each project in one folder: sources, notes, decisions, audit trail, handoff and final files. Any agent can resume from it. Type `/keystone` at any point, even halfway through a task, and the agent:

1. Works out which project the session is about.
2. Finds or creates its folder, `Workings/<Project>/` (or wherever `KEYSTONE_ROOT` points).
3. Moves the session's files in and updates `index.md`, `wiki/`, `IDEA.md`, `AUDIT-LOG.md` and `_handoff/`.
4. Keeps following the folder protocol for the rest of the session, so a different account, model or tool can carry on with zero chat history.

## Who keystones

The keystone is never passed along. Whichever AI you ask to keystone does it itself, even when it delegates other work.

## Layout

One project, one folder. There is no central audit log, no central decision ledger and no folder numbering.

```
Workings/
  INDEX.md          lists the project folders
  <Project>/
    index.md        catalog of the project, one line per page
    IDEA.md         story journal: how the project got here, and why
    AUDIT-LOG.md    dated record of changes, append only
    raw/            sources, never edited
    wiki/           pages the AI writes and keeps current, decisions included
    outputs/        final files
    _handoff/       STATUS.md, HANDOFF.md, LOG.md, sessions/, PROTOCOL.md
    _bin/           unwanted files, never deleted
```

The layout follows Andrej Karpathy's [LLM wiki pattern](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f): raw sources stay as they are, and the AI keeps a wiki on top of them.

## Upgrading from v3.6.9.0

Run the install line again, then type `/keystone` in a project. The agent updates `_handoff/PROTOCOL.md` and adds the new files and folders. It does not delete anything.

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
