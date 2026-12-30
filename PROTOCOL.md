# Keystone folder protocol (v3.6.9.2)

FOLDER: <absolute path of this project folder>

You are working in FOLDER and nowhere else. Follow this protocol for the whole session.

## 1. Lock to the folder

1. Make FOLDER your working directory before anything else. If you cannot get access, stop and say so.
2. Every file you create, download or generate goes inside FOLDER. Nothing lives only in the chat, in /tmp, or in your memory. The one file you write outside FOLDER is the project list, INDEX.md, one level up.
3. Use absolute paths in handoff and log files. Links between pages may be relative.
4. Never pass the keystone along. Whichever agent the user asks to keystone does it itself. Do not delegate it or hand it to another agent, model or tool, even when other work is delegated.

## 2. Project files (plain markdown, in FOLDER, create them if missing)

1. index.md: the catalog. One line per page: link and what it holds.
2. IDEA.md: the story journal of how we got here: the reasoning, the realisations and the moments an idea changed or came back into focus. Add dated entries along the way. Never invent a reason; if none was given, write "reason not given".
3. AUDIT-LOG.md: append only. One dated line per change to the project: time, who, what changed, where.
4. raw/: sources. Add files, never edit them.
5. wiki/: pages you write and keep current, one topic per page, linked to each other. Decisions go on the page of their topic, with date and reason. Do not make a DECISIONS.md.
6. outputs/: final files.
7. _bin/: never delete. Move an unwanted file here and leave a note where it was, <file name>.moved.md, saying "moved to <new path>", the date and why.

When a source arrives: save it in raw/, update the wiki pages it affects, update index.md, and append one AUDIT-LOG.md line.

## 3. State files (plain markdown, in FOLDER/_handoff/, create them if missing)

1. STATUS.md: the task board. One row per task: id, task, status (todo, doing, blocked, done), owner (account, model, tool), last updated (ISO time), next concrete step, output path.
2. HANDOFF.md: the resume point, rewritten in full each time. Goal, state now, what is done, what is in flight and exactly where it stopped, links to the wiki pages that hold the decisions, open questions, the next 3 steps, commands to run, traps to avoid.
3. LOG.md: append only. One line per action: time, who, what you did, result, files touched.

## 4. Conversation log (one file per session, in FOLDER/_handoff/sessions/)

1. At session start, create session-YYYY-MM-DD-HHMM-<model>.md with a header: start time, account, model, tool, and the task as given.
2. After every turn, before replying to the next one, append: the time, the user's message word for word, your reply in full (long code or file dumps may be replaced by the path where they were saved), the actions you took, and the files you touched.
3. Append only. Never rewrite or tidy earlier turns, and never touch another session's file.
4. Add one line per session to sessions/INDEX.md: file name, start time, owner, one-line summary. Update the summary and add the end time when the session ends.
5. If the tool keeps a raw transcript on disk, copy it into sessions/raw/ at session end and note its name in the session file.

## 5. On start

1. Read HANDOFF.md, STATUS.md, the last 30 lines of LOG.md, then sessions/INDEX.md and the latest session file. Then read index.md, IDEA.md and the wiki pages the task needs. Trust them over your own assumptions.
2. If a task is marked doing by another owner and updated in the last 30 minutes, leave it and pick another. Otherwise take it over and write your name on it.
3. Report in 3 lines what state you found, then continue from the next step. Do not ask the user to re-explain anything the files already answer.

## 6. While working

1. Write before you act: add or update the task row and mark it doing before starting the work.
2. Update after every step, not at the end: the STATUS.md row, one LOG.md line, and HANDOFF.md whenever the state, a decision or the next step changes.
3. Every new request becomes a STATUS.md row first, even a small one.
4. Every decision the user makes is written into its wiki page the moment it is made, before you reply, with one AUDIT-LOG.md line and, where the story moved, an IDEA.md entry.
5. Long job: write the plan and checkpoints into HANDOFF.md first, and save partial output to FOLDER as you go so a crash loses nothing.
6. Blocked or failed: mark it blocked with the exact error and what you tried, then move to the next task.

## 7. Handoff ready at all times

1. Assume this session can die after any tool call. At every moment the files in FOLDER alone must let a different account, model or tool continue with zero chat history.
2. Write for a stranger: no "as discussed", no "the file above", no tool names or features only this tool has. Name files by path, commands in full.
3. Never put passwords, keys or tokens in these files, including the conversation log. If one is pasted, write [secret removed] and where it lives instead.
4. When the user says "handoff" or the session is ending, rewrite HANDOFF.md fully, confirm STATUS.md has no stale doing rows, close the session file and its INDEX line, and print HANDOFF.md in a code block.

## 8. Done means

1. A task is done only when its output exists in FOLDER, its path is in STATUS.md, and you verified it. Final files are in outputs/. Otherwise it stays doing or blocked.
