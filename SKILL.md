---
name: keystone
description: Organize the current work session into a project folder with a handoff that any agent can resume from. Use when the user types /keystone, or says "keystone", "keystone this" or "keystone it", at any point in a session, including halfway through work or at the end.
version: v3.6.9.0
---

# Keystone

Keystone locks a session's work into one project folder and keeps a handoff there that a different account, model or tool can pick up with zero chat history.

## Trigger

`/keystone`, "keystone", "keystone this", "keystone it". It works at any point: at the start, halfway through work, or at the end of a session. Running it again later just updates the same folder.

## Where the folder lives

1. Root: the folder named in the `KEYSTONE_ROOT` environment variable if it is set, otherwise `Workings/` in the current workspace.
2. Project folder: `<root>/<Project>/`, with the state files in `<root>/<Project>/_handoff/`.
3. If the user or the project already names a folder for this project, use that one instead.

## What to do when triggered

1. Work out which project the session is about, from the conversation and the files touched. If you cannot tell, ask in one line before writing anything.
2. Find the project folder. If it does not exist, create it with `_handoff/`, `_handoff/sessions/` and the files below, and copy `PROTOCOL.md` (next to this skill) into `_handoff/PROTOCOL.md`.
3. Move any files this session created into the project folder, so nothing lives only in the chat, in a temp folder or in memory.
4. Update the state files in `_handoff/`:
   - `STATUS.md`: the task board. One row per task: id, task, status (todo, doing, blocked, done), owner (account, model, tool), last updated (ISO time), next concrete step, output path.
   - `HANDOFF.md`: the resume point, rewritten in full. Goal, state now, what is done, what is in flight and exactly where it stopped, decisions made and why, open questions, the next 3 steps, commands to run, traps to avoid.
   - `LOG.md`: append only. One dated line per action: time, who, what, result, files touched.
   - `sessions/INDEX.md`: one row for this session: file name, start time, owner, one-line summary. Update the summary and end time if the row already exists.
   - `sessions/session-YYYY-MM-DD-HHMM-<model>.md`: this session's log. Create it if missing with start time, account, model, tool and the task as given, then append the turns so far: the user's messages word for word, your replies (long code or dumps replaced by the path where they were saved), actions taken and files touched. Append only, never rewrite earlier turns or touch another session's file.
5. Reply short: which project, which folder, what changed.

## Rules

1. Write for a stranger: no "as discussed", no "the file above". Name files by absolute path and commands in full.
2. Never put passwords, keys or tokens in any of these files. Write `[secret removed]` and where it lives instead.
3. A task is done only when its output exists in the project folder, its path is in `STATUS.md`, and it was verified. Otherwise it stays doing or blocked.
4. Blocked or failed: mark it blocked with the exact error and what was tried, then move on.
5. After keystoning, keep following `_handoff/PROTOCOL.md` for the rest of the session: update STATUS, LOG and HANDOFF after every step, not only at the end.
6. When the user says "handoff" or the session is ending, rewrite `HANDOFF.md` fully, clear stale doing rows in `STATUS.md`, close the session file and its INDEX line, and print `HANDOFF.md` in a code block.
