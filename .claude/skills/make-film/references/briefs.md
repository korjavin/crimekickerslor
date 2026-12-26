# Briefs for agents

Agents did heroes, places, effects and scenes in parallel; it was the biggest gain in speed. Review each result by eye, then commit it yourself.
Good split: one hero, one place, or two to three neighbouring scenes for each agent (film two: six agents at once). Scene agents only write code and look at stills; one queue renders (`bash batch/run.sh`). Shared files are changed by one person only: you.

**An agent knows only what the brief says.** Mistakes in our briefs that cost time: a wrong process name to count Blenders, "one Blender" read as one for the whole Mac (the agent waited 15 minutes),
a wrong sticker in the continuity notes. When the author decides something, tell the running agents.

## Common part (put it into every brief)

- Repo `crimekickersgen`, folder `film/`. Our own code only, no bought or AI-made 3D models. Public repo: no personal data, keys or home paths.
- Read first: `.claude/skills/make-film/references/craft.md` in the vault, the docstrings of `kit.py`, `motion.py`, `mocap.py`, `hands.py`, `scene.py`, and the example named below.
- Change only your own files. A shared file needs a fix: work around it, and describe the fix in the report.
- Pictures only through `bash batch/still.sh <work> <name> <script> [part] <frame …>`: it waits for a free slot by itself. Never start a full render, never stop a process you did not start. Write code while you wait.
- Scratch files in your own folder; delete old test pictures as soon as they are replaced.
- Lore: read `Film/Series/Сериал — Факты.md` in the vault. The hero is called Tiebi; only the boss says "Marcel".
- Do not commit. No paid service except ElevenLabs through our scripts, only for what is missing.
- Look at your pictures yourself, compare with the target, correct, repeat. Stop when the remaining differences are small.
- Report, short: paths, what differs from the target, what you decided, **what you did not check**, fixes wanted in shared files.

## Hero

- Target: the approved reference picture. Example: `heroes/tiebi.py` (human), `heroes/rtv02.py` (metal), `heroes/primm.py` (long cloth).
- `heroes/<name>.py` with `build()`. Right height beside Tiebi. Works with `mocap.Move("104_19")` and `"19_08"`, `motion.touch / speak / blink`, `hands.shape`, `h.face.set`, plus the moods in the task.
- Clothes do not cut through the body; clean shadow edges; even outline.
- Deliver: sheet from four sides, reference above model at one scale, heads with every mood, both hands close, a six-second walk clip.

## Place

- Target: the storyboard pictures of its shots. Example: `sets/hall.py` (day), `sets/lobby.py` (night).
- `sets/<name>.py` with `build()`, which returns everything that a scene moves or needs. The docstring gives size, axes, free floor, camera directions and light.
- Put the heroes of the scene into the test renders. Doors and passages must fit the widest. Every object name starts with the name of the place.
- Deliver: a sheet with your renders beside the storyboard pictures.

## Scene

- Give: the scene's entry in the scene list with its "We must understand", shot ids, continuity (who wears and holds what **before and after**), decisions of the author, the scenes before and after.
- Example: `scenes/s208_boss.py`, `scenes/s210_hand.py`, `scenes/s212_organ.py`, helpers in `scenes/two_common.py`.
- The viewer understands every shot without the narrator. Every cut is earned: we see how people came and why they go.
- People act; hands touch what they touch; feet do not slide; background people react.
- Stills until every shot is right. The file must render in full size and in frame ranges.
- Checks: at least three stills of every shot (start, action, end), a close still of every contact, more of unusual poses. After the render you, not the agent, look at the sheet of every 9th frame.
- Deliver: script, sheet of stills, and one sentence per shot on what the viewer understands.
