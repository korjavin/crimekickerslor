# For any agent that works here (Codex, Claude Code and others)

Lore vault of Crime Kickers. Its films are made from here with the code in the sibling repo `../crimekickersgen/film/`.
Both repos are public and work happens on branch `film` in both.

## A new film or episode

Use the skill `make-film` (`.claude/skills/make-film/SKILL.md`; Codex finds it through `.agents/skills/`). Before any idea about the plot read, in this order:
1. `Film/Series/Сериал — Начать здесь.md`
2. `Film/Series/Сериал — Факты.md`: what must not be broken
3. the last `Film/Series/Сериал — Часть N.md`

The plot comes first and needs the author's yes. No storyboard, voices or 3D before it.

## Always

- Talk to the author in Russian, short, result first. Languages of the files: `Meta/Working Principles.md`.
- Films one and two are final. Do not render, change or upload them again. Only the author makes a video public; never delete one.
- ElevenLabs may be used freely. Any other paid service: ask first.
- Keys: `kv get <name>` (local stash). Never print them or write them into a file. No e-mails or home paths in the repos.
- Commit and push finished steps to `film` in both repos, own files only. Merge to `main` only when asked.
- A question of canon goes to the author, never solved silently.

## Where the skills speak of Claude's tools

| They say | Without Claude Code |
| --- | --- |
| skill `stash` | `kv get`, `kv set`, `kv ls` |
| skill `agterm-ask`, `show.py` | The scripts run from any agent inside agterm if `~/.claude/skills/agterm-ask/ask.py` exists. Otherwise ask in the chat |
| skill `revdiff` | The command `revdiff --only=<file>`, or let the author comment in the chat |
| "in the background", "wait for the notice" | A long-running terminal session; look at it now and then |
| agents, `spark-creative-igniter` | Your own subagents; the role texts are in `.claude/agents/`. None available: do the work one after another. The blind viewer must be a fresh session that has not seen the plot |
| skill `brainstorm` | `fanout.sh` asks agy and Codex; the third voice is `claude -p` or your own subagent |

## Codex sandbox (tried on 26 December 2026)

- Start in this folder with the second repo writable: `codex --sandbox workspace-write --add-dir ../crimekickersgen -c sandbox_workspace_write.network_access=true`. Without `--sandbox` a folder that Codex does not trust yet opens read-only, and `--add-dir` is ignored.
- **Blender finds no graphics card inside the sandbox.** It ends without a picture and hardly says why ("no default Metal device available"). Run every command that starts Blender outside the sandbox, with the author's approval: `blender`, `film.py`, `batch/run.sh`, `batch/still.sh`.
- `.git` is read-only in the sandbox: `git commit` needs approval too.
- `kv`, `agtermctl` and the network work inside, if network access is on (the `-c` part of the command above, or Codex's settings).
