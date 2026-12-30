---
name: keystone
description: Keep the current work session in one project folder (sources, wiki, story, audit log, handoff, final files) that any agent can resume from. Use when the user types /keystone, or says "keystone", "keystone this" or "keystone it", at any point in a session, including halfway through work or at the end.
version: v3.6.9.2
---

# Keystone

Keystone keeps a session's work in one project folder: sources, notes, decisions, audit trail, handoff and final files. A different account, model or tool can continue from it with zero chat history.

## Trigger

`/keystone`, "keystone", "keystone this", "keystone it". It works at any point: at the start, halfway through work, or at the end of a session. Running it again later just updates the same folder.

## Where the folder lives

1. Root: the folder named in the `KEYSTONE_ROOT` environment variable if it is set, otherwise `Workings/` in the current workspace.
2. Project folder: `<root>/<Project>/`. One project, one folder. Folder names carry no numbering.
3. `<root>/INDEX.md` lists the project folders, one line each. It is the only file shared between projects: there is no central audit log and no central decision ledger.
4. If the user or the project already names a folder for this project, use that one instead.

## Folder layout

1. `index.md`: the catalog. One line per page: link and what it holds.
2. `IDEA.md`: the story journal of how the project got here: the reasoning, the realisations and the moments an idea changed or came back into focus. Written along the way, like a handoff. Add dated entries. Never invent a reason; if none was given, write "reason not given".
3. `AUDIT-LOG.md`: append only. One dated line per change to the project: time, who, what changed, where.
4. `raw/`: sources. Add files, never edit them.
5. `wiki/`: pages you write and keep current, one topic per page, linked to each other. Decisions go on the page of their topic, with date and reason. Do not make a `DECISIONS.md`.
6. `outputs/`: final files.
7. `_handoff/`: `STATUS.md`, `HANDOFF.md`, `LOG.md`, `sessions/` and `PROTOCOL.md`.
8. `_bin/`: unwanted files. Never delete: move the file here and leave a note where it was, `<file name>.moved.md`, saying "moved to <new path>", the date and why.

## What to do when triggered

1. Work out which project the session is about, from the conversation and the files touched. If you cannot tell, ask in one line before writing anything.
2. Find the project folder. Create whatever is missing from the layout above, and copy `PROTOCOL.md` (next to this skill) into `_handoff/PROTOCOL.md`. If an older copy there differs, first move it to `_bin/` and note the move in `AUDIT-LOG.md`. Add the project to `<root>/INDEX.md` if it is not there.
3. Move any files this session created into the project folder, so nothing lives only in the chat, in a temp folder or in memory: sources to `raw/`, notes to `wiki/`, final files to `outputs/`. Other working files, such as code, may keep their own subfolder.
4. Update the project:
   - `wiki/`: bring every page this session touched up to date. New facts and decisions go in; a replaced claim is marked as replaced, with the date.
   - `IDEA.md`: add what this session taught about how and why we got here. Skip it if nothing new was learned.
   - `AUDIT-LOG.md`: append one dated line per change.
   - `index.md`: one line for every page, new and changed ones included.
5. Update the state files in `_handoff/`:
   - `STATUS.md`: the task board. One row per task: id, task, status (todo, doing, blocked, done), owner (account, model, tool), last updated (ISO time), next concrete step, output path.
   - `HANDOFF.md`: the resume point, rewritten in full. Goal, state now, what is done, what is in flight and exactly where it stopped, links to the wiki pages that hold the decisions, open questions, the next 3 steps, commands to run, traps to avoid.
   - `LOG.md`: append only. One dated line per action: time, who, what, result, files touched.
   - `sessions/INDEX.md`: one row for this session: file name, start time, owner, one-line summary. Update the summary and end time if the row already exists.
   - `sessions/session-YYYY-MM-DD-HHMM-<model>.md`: this session's log. Create it if missing with start time, account, model, tool and the task as given, then append the turns so far: the user's messages word for word, your replies (long code or dumps replaced by the path where they were saved), actions taken and files touched. Append only, never rewrite earlier turns or touch another session's file.
6. Reply short: which project, which folder, what changed.

## Rules

1. Write for a stranger: no "as discussed", no "the file above". Name files by absolute path and commands in full.
2. Never put passwords, keys or tokens in any of these files. Write `[secret removed]` and where it lives instead.
3. A task is done only when its output exists in the project folder (final files in `outputs/`), its path is in `STATUS.md`, and it was verified. Otherwise it stays doing or blocked.
4. Blocked or failed: mark it blocked with the exact error and what was tried, then move on.
5. After keystoning, keep following `_handoff/PROTOCOL.md` for the rest of the session: update the wiki, IDEA.md, AUDIT-LOG.md, index.md, STATUS, LOG and HANDOFF as you go, not only at the end.
6. When the user says "handoff" or the session is ending, rewrite `HANDOFF.md` fully, clear stale doing rows in `STATUS.md`, close the session file and its INDEX line, and print `HANDOFF.md` in a code block.
7. Never pass the keystone along. Whichever agent the user asks to keystone does it itself. Do not delegate it or hand it to another agent, model or tool, even when other work is delegated.
