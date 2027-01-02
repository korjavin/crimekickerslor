---
name: make-film
description: "How to make a Crime Kickers animated film from a script to YouTube with our own Python + Blender kit (sibling repo crimekickersgen/film): plot, storyboard, heroes, scenes, voices, render, checks, English captions, German and Russian dubbing and subtitles, YouTube release, and lessons from the first seven films.
TRIGGER when: the author wants a new film, episode, trailer or scene, or a change to an existing film ('следующий фильм', 'следующая серия', 'третья серия', 'сюжет серии', 'новый сценарий', 'снимаем', 'переделай сцену', 'make the next film'); also for a new hero, place, effect or voice for a film, final export, release preparation or episode localization (дубляж, озвучка, субтитры, перевод серии).
DO NOT TRIGGER for: comic pages, still panel prompts, or lore editing with no film in view."
---

# Make a film

The first film (25 December 2026, 17 scenes, 11:09) took about a day of work and proved this method. The author's verdict on the second version: "much, much better",
and after the premiere: good as a whole, small flaws in **fingers** and **shadows**. The second film (15 scenes, 6:59) took one more day; the author after watching: "great".

- **Code:** `../crimekickersgen/film/` (sibling of this vault). Heroes, places, effects, scenes and sounds are all code or small files in git.
- **Story so far:** `Film/Series/`. Read, in this order, `Сериал — Начать здесь.md` (world, heroes, signs, the author's taste), `Сериал — Факты.md` (what must not be broken: looks, limits of powers, where every thing is now, open questions) and the file of the last part. Exact words of the films: `Часть N — реплики.md`; pictures in order: `Часть N — кадры.jpg`. For the plot you need nothing else from the vault.
- **Decisions:** `Film/Film — Working Document.md` (film one), `Film/Film 2 — Working Document.md`. A new film gets its own working document.
- **Film one is final** (the author, 25 December 2026): public at https://youtu.be/Bwq8cD5vGCU. Do not render or upload it again; use it as the example.
- **Film two** is at https://youtu.be/YG8TkYK6H24, accepted by the author on 26 December 2026, who publishes it on a schedule. Do not render or upload it again. When it is public, set `status: released` in `Сериал — Часть 2.md`. Its film, subtitles and scene clips are in `crimekickersgen/out/film2/` on the author's Mac only (not in git).
- **Details:** read [references/craft.md](references/craft.md) before you write a scene, a hero or an effect. Read [references/briefs.md](references/briefs.md) before you give work to agents.
- Talk to the author in Russian, short, result first. English is the original film language. Every final or corrected episode also gets German and Russian audio and subtitles.

## What matters most

Write for children first. At a subtle inference or callback, let the narrator supply
the missing fact in plain words right when it matters. Hold for the reaction.
After “So were you,” a child needs to hear that Windman and Primm used to be
one robot. Keep the joke itself for the audience to discover. At story and board
review, ask a fresh viewer what made the character change their mind before
giving any hints. Revise if the answer depends on help from an adult or the wiki.

For an invisible cause such as a radio link, show what worked before, the
character's action and what stopped working. If a child misses the connection,
try one short narration beat over the consequence. Name who controlled what
and how the action changed it. Leave room for the character's own discovery.
Test the revised passage without a hint by asking “What happened here?” and
“How do you know?” Record what the child says, separately from adult guesses.

1. **Will a viewer understand it?** This is the author's main worry, above beauty. Both big corrections after the finished film were story holes, not picture faults.
2. **Every cut must be earned.** For each cut ask: who left, how, and why? How did they get into this position? If the answer is only in our heads, a shot is missing.
   Film one failed here twice: a robot took a hero and suddenly his friend was walking away; two heroes merged and suddenly lay on the floor.
3. **A cause is shown, not told.** The signal had to be seen flying from the badge over the city into the robot's head. "A robot comes round the corner" was not clear.
4. **Real movement.** Heroes act. No slide show of stills, no AI-generated video (characters change from clip to clip).
5. **Plot before polish.** The author stopped the work on a nice scene because the plot was not settled. Do not build scenes for an unapproved story.
6. **Everything is reusable.** Prefer a tool or a hero in the kit to one-off work. Free and our own before paid.
7. **The lore is a test, not a memory.** Check the plot and then the storyboard line by line against `Сериал — Факты.md`. A conflict goes to the author; it is never solved silently.
8. **The deciding action fills the picture.** In film two tiny Tiebi pulled the lever that saves everybody, and a fresh viewer did not see it until the camera went close.

## Working with the author

- **Mac notifications (author, 1 January 2027).** Whenever work needs the author's decision, open and verify the review or player first. Immediately post a macOS desktop notification from the same agterm session in a separate command while the review waits. Use `bash .claude/skills/make-film/notify-review.sh "Crime Kickers · Серия 7" "Открыта проба походки. Жду решения по модели."`, adapting the episode and decision to the current task. Run outside the sandbox for macOS access. The script falls back to native macOS notifications with sound when agterm reports a badge only. Check the reply. If it fails, tell the author in chat. Command acceptance does not confirm the banner was seen. Continue collecting the original review result. Skip notifications for routine progress.

- Generate, show, get a yes, go on. Show variants a / b / c, name your favourite, and ask one decision per question.
- Use agterm for the author's review from the first treatment through the full cut. Keep long drafts out of chat. Send text to `agtermctl review open FILE --wait`. Use a playable local HTML overlay for clips and complete films. Use revdiff only if requested. Reserve YouTube for an explicitly authorized upload. The old size guidance for embedded clips does not apply to a separate local MP4.
- **Keep the reply.** From the vault, run `bash .claude/skills/make-film/review.sh video "$work/review5.html" "$work/reply-cut5"` or `bash .claude/skills/make-film/review.sh text "$draft" "$work/reply-story1"`. Use absolute input paths, an existing private work folder outside tracked files and a fresh receipt directory for each request. The wrapper runs the same blocking commands and saves stdout as `reply` before writing the exit code to `status`. Send the Mac notification separately as soon as the review is ready.
- Keep the waiting command active. Record its terminal handle, receipt path and cut version in private session notes. On timeout resume the same wait. After interruption check the saved status and reply, then collect any outstanding terminal output. A missing status means the result is unknown. Check the original process before reopening. Read all inline notes and the complete returned value. Check the peer mailbox too when collaborating.
- Text reviews print the review ID on stderr, captured in `diagnostics`. Recover that exact review with `agtermctl review result ID --wait --json` if the original command was lost. agterm retains only the latest 32 answers. HTML overlays use the blocking process and its saved JSON instead. For either command, exit 0 means submitted, 2 cancelled or dismissed, 1 error.
- A zero exit or a submitted form confirms transport only. If `outcome` is `submitted` and `value` is blank, ask once whether this exact version is approved, needs reopening or has notes. A dismissal is unresolved. A clear answer in chat also counts. Act on it immediately. Never infer approval from the player reaching the end.
- Show a **moving clip with sound** early. The author cannot judge the engine by stills, and asked for a real clip as proof.
- The author looks first at hands, then faces, then the walk. Check these yourself before showing.
- Log every decision the same day in the film's working document, and write "Decided alone" when nobody was asked. A choice such as winter or summer belongs to the whole film: ask once, early.
- While awaiting a decision, continue independent work. Choose and log routine implementation details. Keep canon and pending approval decisions with the author. End with an honest list of doubtful spots.
- Commit and push after every accepted step, both repos, only your own files. **Both repos are public:** no keys, e-mails, home paths. Other changed files there belong to the author.
- ElevenLabs may be used freely and should be. **Any other paid service: ask first.** Keys only from stash (skill `stash`), never printed.
- Only the author makes a video public. When authorized, upload as unlisted, to the project's own channel @crimekickers (`youtube.py who` shows it; the personal key in stash is a different channel). The key could also delete and publish: never do that.

## The road, step by step

Each step ends with something the author has seen. Steps marked ✋ need a yes, unless the author has said to go on alone.

### 0. Set up
- Look at the branches and `git status` of both repos. Both films and this skill live on branch `film` in both repos; the main branches do not have them unless somebody merged them.
- Tag the code of the last film before you touch shared files (`kit.py`, `motion.py`, heroes): a change there changes old scenes when they are rendered again.
- **The tools know films by name.** Film two is the word `two`: `film.py` (`TWO`), `subtitles.py`, `board/shots_two.py`. Ids and scene files of film N start with N (`205a`, `s205_dark.py`),
  so pictures, voices and clips of all films lie side by side. The word `three` already works in every tool. For film three write:
  `board/shots_three.py` and `board/audio_three.py` (copy the form of `_two`), scenes `scenes/s301_<name>.py` and up, helpers in `scenes/three_common.py`, and the list of scenes in `THREE` in `film.py`.
  Part Four has a `four` board folder but no `FILMS` entry. The reviewed Dinner cut uses `board/dinner.py`, `board/dinner_motion.py`, `batch/dinner_night.py` and `batch/dinner_finish.py`. Check the actual edit against the working document before choosing a render path. The earlier pedal cut has different timings.
- The cards with the name are ready: `s17_card title3` (scene `300`) and `s17_card end3`. A card in the storyboard is a shot without references and text, and its clip must lie in `board/pics/` first:
  `blender -b --python scenes/s17_card.py -- <dir> title3 half`, then `ffmpeg -framerate 24 -i <dir>/f_%04d.png -pix_fmt yuv420p board/pics/300a.mp4`.
- **Tag the finished film** in the code repo (`film-one`, `film-two`).
- Keep the work folder of the render where it survives (`crimekickersgen/out/`, git-ignored), not in a scratch folder.
- Check the disk: a full-size scene takes gigabytes until its clip is made. Keep 20 GB free.
- Look at "Improve before the next film" below, and offer the author the first points.

### 1. Plot ✋

#### Opening and audience retention experiment

The author saw about 60% of Part One's viewers still watching at 0:30, 35% at 1:00 and 14% at 4:00, roughly steady from there to the end. The sample was small. Test whether a clearer opening helps before speeding up the whole film. These figures describe one episode and are not targets.

- While drafting, start the clock at the first frame, including any title or recap. Aim to show a surprising situation or conflict within 5–10 seconds. Let the audience see it before explaining the setting.
- By 0:30 a child should be able to say what the lead wants right now and what stands in the way. A deeper motive can emerge later.
- Across the episode, mark a fresh reason to keep watching roughly every 20–30 seconds in the scene list. A joke, discovery, reversal or quiet choice can do it. A cut alone changes nothing. Use gaps to spot repetition and preserve time for reactions.
- Check the actual timings on the first sound board and again on the final cut. Pause a fresh viewer at 0:30 and ask “What does the character want? What's stopping them?” Record the answers before offering clues. If the goal is unclear, revise the opening and test again.
- When retention data becomes available, compare the curves at 0:30, 1:00 and 4:00 and inspect the scenes around steep drops. Record sample size when known and keep causal explanations tentative.
- Read the lessons from Parts Five through Seven before briefing the team. Bring the author a complete short Russian retelling through the payoff and tag, including the actual reprise if someone promises an encore.
- Start from "Где мы остановились" in the last part. Fresh ideas: skill `brainstorm`, with the introduction, the facts and the last part as its brief.
- One lead with one want. One line for the whole film. A main question that the end answers.
- Write the arc in plain Russian for the author (example: `Film/Фильм — Арка сюжета.md`), then a scene list in English (`Film/Film — Scene List.md`).
- Every scene gets a line **"We must understand: …"**. It is the test for the storyboard, the scene and the final check.
- Choose three or four **signs** that carry the story without words. Show each first as a joke, later in earnest. Film one: the sticker, the signal, the size, the steel.
- Show a power and its weakness before the story needs them.
- What did not work: turns that happen by reading a document; a forced moral choice; a signature that defeats a corporation; several separate beginnings.
- Film two worked because one weakness (wind cannot look into a closed box) was the joke, the trap and the lesson. Look for such a knot.
- Do not let a hero say aloud what the others must not hear, and ask of every line: who else is in the room?
- Canon questions go to the author. Film-only facts are logged as film-only.

### 2. Storyboard with sound ✋
- **Series end card (author, 1 January 2027).** Use the animated Blender card from `film/scenes/s17_card.py` in the very first sound board and carry that same shot into the finished edit before the tag. Add a dedicated `endN` entry following Part Five's `510z` and Part Seven's `end7`. Keep the rotating purple rays, halftone dots, ink outlines, staggered bounce, gold CRIME KICKERS and cream END OF PART [NUMBER IN WORDS]. Match the 72 frames at 24 fps unless the author asks for different timing. Check the first, settled and last frames against Part Five. Never substitute a plain static title, a board label or the Part Six card. Leave existing films untouched.
- Use the review procedure above. Adapt `film/board/seven_review.html` and `film/batch/seven_preview.py` for the current episode. Keep the HTML and H.264/AAC MP4 siblings. Use a visible play-with-sound button, controls, a playback counter, pause-and-insert-time and a comments form. Include a distinct approval action or clear approval wording. For revisions label the cut, add jumps to the corrected beats with a little lead-in, and preserve time and play state on language changes.
- Verify with `agtermctl session overlay page --text --target "$AGTERM_SESSION_ID"`. Check the expected cut, duration, controls and error state. A poster or a counter at zero proves no motion. Check advancing time during playback without interrupting the author. A document viewer may show a still. The wrapper uses `agtermctl session overlay open --html "$PWD/page.html" --cwd "$PWD" --js --target "$AGTERM_SESSION_ID" --block` from the page's directory.
- The author wants the first sound board to feel like a story told aloud. Give the
  narrator complete thoughts that carry across picture changes. Use an original
  background score under the action, duck it for speech, and let it drop out for
  a crucial sound or exchange. Listen to several cuts together with the picture
  hidden. A child should be able to follow the thread between the short replies.
- Test the hardest joke in context with a fresh viewer before locking voices. Use the questions under Part Five below.
- `film/board/shots.py`: one picture per beat with id (`03a`), references, description, lines, shortest length. `python3 film/board/make.py` makes pictures (ElevenLabs), voices and a film to watch.
- This is the cheapest place to find holes. Do the cut test (point 2 above) here on every pair of shots.
- Follow one prop through the cut. Point to who holds it before and after each shot. If a second attempt teaches the same rule, try cutting it. In part three Primm stays down, the robots pass the box and Windman scans the route. Losing the box again cost nine seconds and made it look as if there were two boxes.
- For each change of place, group or goal, record a short continuity note in the scene list. Carry it into the brief for the next scene. Include the last visible positions, who knows what, prop holders, open doors, the action causing the change and the first visible result. If we cut away to a reaction, compare the returning character with their last appearance too.
- Have a fresh viewer stop at the new location and explain who moved, why now, who saw them and what they left behind. Ask which visible action proves it. A correct guess from dialogue alone can hide a missing shot. Omit routine travel when the departure and arrival are clear. Keep the moment someone chooses to leave.
- Part Four example at 02:20.750 in the 4:06 cut. Tiebi offers the table. Pho-boman is still there. Next he faces a patrol outside. The missing action is his voluntary surrender. Show him leave and approach the patrol before “Found him.” Check that the audience distinguishes surrender from an ambush.
- **Blind viewer:** give the pictures and lines to an agent that does not know the plot and let it retell the story. In film two it found nine places to mend before any 3D.
- Check small things in every picture: bowls of people who still wait for soup are empty; who can see the sticker; which name each person uses.

- Test the entire cause and effect on a newcomer, then test the edited pictures separately. In Part Four written summaries made the cold and pedals sound clear while viewers missed them. Show a cause, a visible consequence and someone acting on it before scaling up to a city. Keep a second version of a gag only if it changes the outcome.

### 3. Voices ✋
- Listen to several adjoining scenes as one conversation. Leave room for complete thoughts, reactions and recurring music. Let a dry narrator connect decisions. Reserve clipped speech for a deliberate payoff like the interrupted dinner farewell in Part Four.
- `voice.py` gives the sound and the time of every letter, which moves the mouth. Lengths of lines set the lengths of shots, so voices come **before** scenes.
- Let the author hear voices with real lines. `audition.py` makes new narrators from a description. The narrator of film one is the "tired detective" (id in `board/shots.py`, `N`); the author rejected "Ivan".
- An odd name is written for the voice as it sounds ("Tybee") and in subtitles as it is spelled ("Tiebi"): `subtitles.py` turns it back.
- When a voice changes, record **all** its lines again at once and search for leftovers. The old narrator stayed in some scenes, and the author noticed.
- Narrator: dry, short, one or two sentences. He explains what a picture cannot, and never repeats what we see.

### 4. Heroes and places ✋
- Compare a full-size audience crop with a finished earlier shot. Start from the detailed adults in `film/scenes/five_audience.py` where appropriate.
- What exists: heroes `tiebi, windman, primm, phoboman, rtv02, daughter, boss, lunchlady, children` in `heroes/`; places in `sets/`; `things.py`, `fx.py`, music and sounds in `sound/`. List them before making anything new.
- New hero: reference pictures (front, side, back) → ✋ → model in code → sheet from all sides beside the reference → walk clip → ✋. Agents can do heroes and places in parallel.

### 5. One pilot scene ✋
- Pick a moving contact or a difficult silhouette for the pilot. Test the final camera and neighbouring cuts. Run the grip checks below before multiplying a rig across shots.
- Build one hard scene fully, with acting and sound, and get a yes before the others. In film one it was scene 12 (`scenes/s12.py`), and it became the standard; in film two scene 8 (`s208_boss.py`).

- When the pilot is approved, start full production in the same task unless the author paused it. Carry the approved frames and sound forward. Report completed shots, completed frames, failures and the next check from real queue output.

### 6. All scenes, full size at once
- Film two skipped the half-size draft: 1080p costs only a quarter more. Stills in half size replace the draft. A half-size round is worth it only when the author wants to see a draft first.
- One file per place in a scene. Best examples: `s205_dark.py`, `s208*.py`, `s210_hand.py`, `s212_organ.py`, with `two_common.py`.
- Six agents built the scenes of film two in parallel, two to three neighbouring scenes each. They only write code and look at stills (`batch/still.sh`); one queue renders.
- One render queue with two workers: start `bash film/batch/run.sh <work>` **twice**, in the background: two Blenders give about 1.4 frames a second together, three get slower (16 GB of memory).
  A scene is ordered with `touch <work>/ready/205`. The queue makes a sheet of every 9th frame and packs the frames of finished scenes.
- Look at every sheet yourself as soon as it is there. Bad range: `batch/redo.sh <work> <scene> <part> [first last]` renders only these frames.
- Look at sheets in story order: clothes, light, time of day, who holds what. Faults between scenes are only seen here.

#### Required draft review

Before showing any board, animated draft or revision, run the three sibling skills review-film-props, review-film-arms and review-film-continuity without waiting for author feedback. For boards inspect poses and map the cuts. For Blender call draft_review.review before encoding and run the cut check on the joined edit. Resolve or explicitly document each finding with its frames and evidence. Missing coverage remains open. Repeat after edits. Keep the report with the draft.

Every flashback uses the original earlier episode picture wherever the action already appeared. Log source frames, preserve staging, apply a consistent grey grade even to very short repeats and return to the same geography. Do not recreate an available shot. Ask for missing footage if necessary.

#### Contacts and cuts before review

- For a handoff, find the last frame held by A alone, the shared grip and the first frame held by B alone. Drive the prop from the posed hands. Compare both proposed positions and angles at the switch. In `s310_tea.py` Primm holds the handle, Windman supports the base and the positions agree within 1 mm before Primm releases.
- Check **every frame** around contact and release in the final camera. Every ninth frame can miss a hand crossing a face. If the view is ambiguous, inspect from the side to distinguish overlap from penetration. Check the path of wrists, elbows, feet and moving lids. In part three the fingers clear the carton before the flaps close. On the way out Tiebi holds on until his boots touch snow.
- For a close grip, check the posed mesh in the prop's coordinates. Include thumbs, fingertips and forearms. Measure contact with the handle separately from clearance to forbidden surfaces. In part four, the magnets touch the rail while the hands stay outside the crate. Primm pushes the rim of the dish. Only the spoon touches the butter. Run these checks on every source pose even when the preview skips frames. Keep the measurements beside the render and review the actual cut for misleading overlaps.
- Check the last second of one scene together with the first second of the next. Match poses, screen direction and hand occupancy. If someone changes sides, show the crossing or establish the new angle. In 308–309 we had to show Primm getting up beside Windman and Pho-boman approaching.
- Treat recurring background people as actors. Check their faces and silhouettes at viewing size, give them different reactions and keep their seats consistent. In 408f two smooth ovals meant as blankets hid the bodies. Test a moving sample before multiplying a crowd.
- Inspect a short clip at normal speed and in slow motion when playback is available. If working from stills, use consecutive frames from the joined video and say what remains unverified. A blind retelling tests comprehension. It can miss a bad grip.

### 7. Join
- `python3 film/film.py <work>/work <work>/out three` (the queue keeps frames in `<work>/work` and clips in `<work>/out`; `three` names the film) levels the sound and joins the film. It renders again what is older than its own script, so do not touch a script after its last render.
- After a change in the kit or a hero, order the scenes that must be made again.
- For a partial render, follow `film/batch/README.md`. Check the decoded audio length and cue positions across the first restored frame. Keep the video filter separate from the audio mix in `mix.py`. A change between RGB and RGBA once restarted the sound while the reported track lengths still matched.

### 8. Check, then subtitles
- Keep the final English master and SRT, exact frame rate and frame count, ordered speaker and take IDs with word or letter timings, isolated voices, score, effects, mix settings and any reused source ranges. The release agent needs these for both dubs. Preserve the audio assets through cleanup.
- Review joke timing in the encoded master with captions on and off. Check the Part Five revision procedure below when the author approves everything except one beat.
- With Blender's own Python (it has numpy): `B=$(ls /Applications/Blender.app/Contents/Resources/*/python/bin/python3* | head -1)`
- `$B subtitles.py <out dir> <out.srt> three` finds every line in the finished film. Read its list "not heard anywhere".
- `$B check.py <film.mp4> <sheets dir> <out.srt>`: lengths, black frames, silence, loudness, lines not heard, and **jumps**, frames that differ from both neighbours. Look at every row of its sheets.
  It finds the flap of cloth that covered a face for one frame, which a sheet of every 12th frame misses. A very short word ("No.") may be reported as not heard.
- `$B sound_places.py <work>/work <work>/out three` compares the place of every sound with its plan. ffmpeg once mixed one clip 20 seconds off without an error; `join.py` again mends it. Run it after every join.
- Repeat the continuity check on the joined master after timing changes. From the generator root run `python3 film/check_cut.py movie.mp4 3378 review.jpg` for one cut in a constant-rate MP4. Use the zero-based first frame of the incoming shot from the final edit. The top row ends on the outgoing frame and the bottom starts on the incoming frame. Watch the surrounding action with sound as well. A jump detector cannot spot missing decisions. For an insert, recheck both new boundaries, subsequent cues, captions and the post-credit scene.
- For dialogue, check three things independently. Locate the recorded voice in the decoded mix, inspect the speaker's mouth before and during the line, and check who is visible when each phrase lands. Key neutral mouth shapes one frame before every take to prevent Blender extrapolating speech into narration. Check pauses and lip closures at the release frame rate. A preview on twos hides short errors. In Part Four the voice was on time but the cut left Tiebi halfway through “All four of us.”
- For continuous actions, include camera changes inside a single Blender take in the cut review. Follow the same hand, handle and screen direction through contact. A cut to the opposite side halfway through lowering a crate looked like a playback glitch.
- **Blind viewer of the finished film:** an agent that knows nothing gets the `.srt` and sheets with a still every 1.5 seconds, and retells the story. In film two it found steam that looked like boulders and the lever nobody saw. Check each of its picture complaints at full size: several were false.
- Then go through the scene list and answer each "We must understand" from the picture alone. Say plainly what you did not check: you cannot hear, and you see stills, not motion.

### 9. Final export and YouTube ✋
- The agent finishing or uploading an episode owns **both dubs and both translated subtitle files**. Start as soon as the English edit and matching captions are final. Include them on every new or corrected cut, even for local delivery without an upload. For an existing master start here and verify its cut. No new plot or picture render is needed for localization alone.
- Follow the generator's [YouTube release skill](../../../../crimekickersgen/.claude/skills/youtube-release/SKILL.md) and its [dubbing procedure](../../../../crimekickersgen/.claude/skills/youtube-release/references/dubbing.md). Register new episode timing, adapt dialogue for children, record with the original cast, mix over the approved score and effects, and time captions to the new voices. Recheck both languages after every change, including the opening and the scene after the credits.
- Before handoff, verify the current cut's DE and RU M4A and UTF-8 SRT pairs directly in `../crimekickersgen/languages/`. Report all four filenames and any unverified listening checks in Russian. Keep English audio and captions intact. The author adds these pairs to the same video in Studio. Leave the files there until the author confirms upload and requests cleanup.
- The agent generating each final or corrected cut must create and verify three localized JPEGs directly in `../crimekickersgen/Covers/` before handing off the film, even without an upload. Use the episode number in `06-EN.jpg`, `06-DE.jpg`, `06-RU.jpg`. Report the folder path and filenames. No archives or subfolders.
- Prepare EN/DE/RU titles, descriptions, chapters, tags and three covers from the final cut. For an authorized upload, apply and verify the metadata and English thumbnail on the exact new ID after processing. Deliver DE/RU files for Studio. For local generation only, prepare the full package without contacting YouTube. Only the author publishes.
- `python3 film/youtube.py upload <film.mp4> "<title>"` → unlisted link for the author. `status <id>` shows when it is ready.
- For an authorized new upload, send the matching English SRT with `python3 film/youtube.py subtitles <id> <film.srt> en`. Repeating this command replaces the English track. Check existing captions first and preserve author-managed tracks. If the key stops working: `youtube.py allow` gives a link for the author, who may be on any computer.
- Verify @crimekickers and check existing uploads before sending a master. If a transfer times out, reconcile it with channel uploads before retrying. Keep earlier videos intact. Use the channel’s current English hook plus “Crime Kickers – Part N” title style unless the author supplies a title.
- Check the intended audience explicitly. For a child-directed film append --made-for-kids to the upload command. The legacy default declares false. Verify the resulting audience, visibility, processing and English caption status. Distinguish an unlisted review link from a public release. Keep private watch URLs out of public repositories.
- For an authorized picture revision, review stills, render, join, check and refresh the full release package. Upload the revised master as a new review video only when authorized. Preserve the prior master. For dub or caption changes alone keep the original video and ID.
- Match notes to the action in the version the author saw. After shortening a scene, update the board, dialogue cues and scene list, regenerate subtitles from the new master and give the author the **new** review times. Check that YouTube reports processing succeeded and captions available.

### 10. Close
- When the author moves to a fresh session, link a next-episode brief from the series introduction. Record the last visible action and exact final words, resolved questions, open choices and the accepted source cut. Separate on-screen facts from the author’s future intentions. Keep unrevealed designs, names and unlisted links in a git-ignored local note beside the master. Point the next session to the note without copying its contents into the public brief or a blind viewer’s context.
- Log the result, commit, push. Preserve approved and dependent materials. Follow the cleanup guidance below.
- **Add the film to the series:** write `Film/Series/Сериал — Часть N.md` from the finished film, not from the plan, and update the introduction (its last section says how) and `Сериал — Факты.md` (where every thing and person is now, new rules, new open questions).
- Make the pages of words and pictures: `python3 film/lines.py <film.srt> "<vault>/Film/Series/Часть N — реплики.md" "Часть N: реплики" three`, and a sheet with ffmpeg (`-vf "fps=1/6,scale=320:-1,tile=7x10" -frames:v 1`; 70 pictures cover 7 minutes, a longer film needs more rows).
- **Add what you learned to this skill.** Correct what is no longer true.

## Improve before the next film

1. Background people hardly react. Snowflakes close to the camera look like white balls.
2. Hands that change a thing over (cup, bowl) are the weakest moments: a hand passes a thing without a clear moment of letting go.
3. Helpers that live in scene or hero files and belong in the kit: `s09_common.py`, `s07_people.py`, `two_common.py`, and `soften / ribbon / square / along` in `heroes/primm.py`.
4. A new viewer hardly connects names with faces: let somebody say each hero's name while we see that hero, early.
5. A rule must be readable from the picture alone. The box that is never empty (scene 6) needed the narrator.
6. If a person knows something important, show how. Nobody understood why the lunch lady knew where the boss was.
7. Nobody but the author hears the film before it is shown. We measure loudness and find words, not whether the sound is right.

Done for film two: fingers close joint by joint until they touch, one shadow cure for all (`kit.clean_light`), the robot's thumb moves, missing frames only.

### Lessons from Part Five

#### Story and blind review

- Start from the accepted master. Reuse the actual lead-in with its sound when continuing the same moment. Keep the last observation separate from guesses about its cause. Resolve this episode’s promise before leaving one concrete sight or sound for the next. Its explanation can stay open.
- Draw the chain of evidence. Who owns the object, how much is at stake, who sees the trick, why do witnesses cooperate, and what happens to each planted prop? In Encore the parents contribute a million forints, the sun marks the envelope, the audience sees the false bottom, and the cook finally uses the key. Show the physical method of a fake power. Give the supporting cast fresh business instead of repeating a dinner gag.
- Separate clarity, surprise and emotional payoff. Give a fresh session the cut without the pitch. Ask for a retelling first, then ask who acted, what they expected, what changed, where they laughed or lost interest and what remained unanswered. Record actual answers. High prose scores missed the absent encore. Repeat on the timed board and final footage with new viewers.
- Let a character drive the spectacle. The girl cues the moon, Primm risks being seen, then chooses to be seen. For a reprise repeat the cue, change who reacts and show the consequence. “Bless me” becomes “Bless you” when the sneeze changes owner. Face the speaker toward camera and keep both performers geographically clear. Replace vague warnings like “Don’t you dare” if the viewer cannot predict the danger.
- Test supernatural changes with someone who has never read the rules. After “A million!” growth alone looked arbitrary. Tie emotion to a measurable consequence. “How proud was Dad?” starts on the reaction. “About three feet.” lands as the beret lifts the bunting. Split the captions at the reveal so the eye cannot read ahead.

#### Performance and continuity

- Keep a seat map with faces, wardrobe, props and changes such as a missing watch. Preserve hair, eyelids, mouths, collars and cuffs in medium shots. Stagger reactions along rows. Check reverse angles for disappearing spectators. In Encore only the tag called for an empty hall.
- Score the movement early. Try a brisk cue on the first gesture, short arcs or star trails following the action, a drop in music for the sneeze and space for the reply. Protect the quiet tag. Compare the intended mood with actual playback when available. Waveform alignment cannot assess comic energy.

#### Rig and camera

- For a handover, sample each posed hand with `s07_people.tips`. Interpolate the prop between the two actual grips during contact, then animate free fall from the last grip. Check the first hold, exchange, second hold and release in the rendered shot.
- On a tight disk, stream frames into one encoder per shot and run a single Blender worker. Keep the disk reserve intact. Check the joined file against decoded shot frames and compare speech onsets in the encoded audio with the recordings (see `batch/encore_audit.py` and `batch/encore_sync.py`).
- For a brim or another thin surface, inspect full-resolution crops while the prop rotates. Check all finger pads against the surface. For a container, check the whole silhouette of the actor beside it and the bounds of the contents before release. Delay sideways motion until the object clears the opening.
- For thin objects such as a key or envelope use `five_magic.pinch` for a downward grip. Use a separate palm-up support pose under a brim or tray. When collision avoidance moves an arm, propagate its correction through the returned finger matrices too. From `film` run `blender -b --python-exit-code 1 --python batch/encore_hands.py` to compare prop anchors with the evaluated bones. This validates the skeleton only. Inspect the prop at the exchange and during rotation in the actual camera.
- For an extended arm, check the silhouette all the way from shoulder to prop. A straight-on forearm can obscure the far shoulder. Check both sides of each cut for a change of hand. Keep the transfer visible. For a stage gag, leave a beat between the physical reaction and its spoken answer. Use 24 kHz or higher for sound alignment when the effects include high bells.

- Diagnose a reversed wrist before changing the shared rig. In 505b and 509a the pose targets were inverted. Separately, apron clearance left stale prop anchors 104 and 222 mm away. Adapt the three Encore regression poses to new actors and compare the thumb/index midpoint to evaluated bones after every correction (within 0.1 mm in Encore). Keep the key hanging during transport and turn it for insertion.
- Trace each shoulder, elbow and wrist through the entire reach. Separate the arms in projection by changing stance or camera. Check the swept lid against the forearm and torso throughout opening and closing. For a tilted container follow its local opening and test the outermost watch or wallet, including frames immediately before it drops.

#### Revisions and reuse

- In the generator inspect `film/batch/encore.py`, `encore_finish.py`, `encore_score.py`, `encore_hands.py`, `encore_audit.py` and `encore_sync.py`. Adapt shot IDs, paths, timing, cast and expected counts in the new episode. Keep the accepted episode intact. Check shared dependencies when selecting shots to rebuild.
- Preserve the reviewed master and matching SRT. For a local narration fix copy the approved picture stream, allow for AAC packet boundaries and encoder priming, and verify decoded frame hashes, audio samples outside the edit, duration and all unaffected subtitle texts and times. Check the joins for audible clicks when playback is available. If timing changes rebuild the dependent cues instead.
- Record which version the author accepted, its link and visibility, and what was checked by listening, sampling frames or signal analysis. The Part Five production history is in `Film/Film 5 — Working Document.md`.

### Lessons from Part Six

#### Test the story with children in mind

- Silence from children is ambiguous. Ask for a retelling without leading questions. Can the viewer say what the antagonist came to do, who disagreed, what both sides promised, who caused the damage and why the final choice changed? If a viewer misses a cause, fix the action or narration before polishing the image.
- Give both sides defensible stakes. Let their disagreement cause a visible consequence. Earn the reversal through a kindness, then repeat the original threat with a different choice. The scout lifts the same person twice. The destination of the second lift proves he disobeyed.
- Keep a meaningful pause for a decision, gag or sound cue. Listen across adjoining scenes for dead air, clipped phrases and disconnected speech. Carry music, room sound and narration through action where appropriate. Decide what moves, changes or sounds during each hold. A narrator can explain a neglected premise to children. A missing physical handoff needs a picture.
- Close the episode’s own question before opening the next one. When the author wants a hidden character, verify the canon first. Keep unapproved names and features out of the picture, credits, captions, description and public notes. Check that the foreground silhouette leaves the messengers visible. Audition the final exchange with the score and without it.
- Run a fresh retelling on the sound board and again on the joined animation, including credits and tag. Use the actual SRT and 1.5-second samples. After material fixes repeat with a fresh viewer. Record what still needs human playback or child feedback.

#### Reuse, production and evidence

- Match the prior release by approved version, including sound. Locate the exact frames by action and speech. A longer edit moves the tag. Record zero-based inclusive source ranges and the first frame back in colour. Grey-grade the entire recalled event including newly animated bridges. Keep the present-day continuation in colour.
- Freeze a keyed shot timeline after voice approval. Assert every picture start, count, spoken take, caption and mix duration against it. Reuse an approved WAV when picture timings match. Check numbered frames after decoding. A successful export alone cannot detect misplaced dialogue.
- On a shared Mac respect the requested scheduling priority. Stream frames directly to the encoder. Check disk space before each shot, lock per shot and keep the last usable render until the replacement passes. Avoid waiting for a transient state such as every sheet existing while another worker replaces them. After a failed job check both its log and the actual output count.
- Use the three review skills before export. Preserve coverage, local ranges and global peak frames. Review the final cuts, including internal camera changes. Triage contact flags by actor, object, intention and visibility. Report unresolved checks. Test revised poses against the whole movement, then repeat checks on the final encode.
- Keep original masters and dependent media. Before an authorised cleanup check project files, timelines, scripts and archive references. A superseded master can still be a source. Remove only confirmed disposable exports or reproducible tests within the authorised scope. Report bytes removed separately from current free space.
- Reference implementations live in film/scout_timing.py, film/scenes/scout_*.py and film/batch/scout_*.py. Adapt the episode-specific timing, paths, roles and geometry. See Film/Film 6 — Working Document.md for the accepted cut.


### Lessons from Part Seven

#### Make the action explain the decision

- Show where a threat comes from before it acts. Searcher travels from America to Budapest before releasing the swarm. Show the family photo and the matching face in the same composition. Identify an offscreen decision-maker by a visible cue if a viewer with subtitles cannot tell who spoke.
- Trace a route around every defensive move. A shutter surrounded by open space offers no protection. Put the threat at the actual opening and let the hero use a signature skill within canon. Steel prevents Primm from phasing. His blade clears the seam and Windman's gust carries the spiders away. Synchronize individual releases to the blade crossing, then show where the threats go.
- Keep people on their established sides of a landmark. Show an entrance before the next close shot. In close-up, replace distant particles with a few articulated creatures, orient feet to the surface and animate their exit. For a familiar effect find the approved scene first. Part Four's `s4freeze.py` uses `fx.Frost` with 24 icicles and peak 0.82. Carry the frost across the lift and thaw it in warmth. A new ice block would need a source.
- Establish safety, show the voluntary return, then repeat an earlier gesture with a changed result. Show the consequence on the character. The visor identifies the former friend as a target. The empty chair and second bowl give the loss time to register. Make the last order specific enough to explain the next threat without revealing a future outcome.

#### Retakes and checks

- Keep an immutable copy of the exact reviewed cut, captions, timing and changed takes before replacing files. Map each comment to its shot and adjacent actions. Preserve the approved version when testing alternatives. Move superseded shot folders aside before a resumable queue runs, including cached PNGs, MP4s and sheets. Track dependencies such as a visor photo sampled from another shot. Rebuild the source first.
- Check each scene's actual CLI. Part Seven's tram and cafe accept an output directory followed by optional frames. Passing a shot key and count there selects the wrong work. See `film/batch/seven_run.py`. Check the full worker exit status, scene logs, exact counts and successful decode before joining or declaring completion.
- Mixed recap and Blender colour tags can reset FFmpeg filter frame numbers. For compatible constant-size sources, use `-reinit_filter 0` before `-i` when sampling by frame number. Verify the last partial sheet exists, set tile rows from the actual number of cuts and use `format=yuvj420p` for MJPEG sheets. Compare a known timestamp with the selected frame. See `film/batch/seven_check.py`.
- For picture-only revisions compare audio stream hashes in each language. For changed dialogue regenerate the affected voices, mouth animation, mix and matching subtitles in all languages. Preserve the other takes, recheck every cut time and verify the actual assembled master. Treat effect labels separately from missing speech in ASR reports. Record whether listening was complete.
- After approval, save the accepted version, actual timed lines, a sheet including the tag and the characters' knowledge at the end. Keep private review links and future plans out of public Git. See `Film/Film 7 — Working Document.md`.

### Lessons from Part Eight

- Check recurring company marks against earlier films. GastroDefense uses `film/things/logo.png` from `s01_advert.py`. Preserve its proportions and lettering on signs and stickers.
- Establish intent with an action a child can recognize. Two masks and a broken lock establish the robbery. The watchmaker shouts for help as he rushes to the safe. Give supporting characters the same facial and costume detail as the leads.
- For a mechanism that reverses, show both actions in the same framing. Show the finger pressing, then lifting, and let the audience see the response each time. A restored video feed should move. Add a short causal narration where tests show a gap. Ask a fresh viewer to retell what happened in both directions.
- Give emotional lines an acting direction for Eleven v3. Keep the tag outside captions and lip alignment. Check the actual recorded words, pauses, pace and reaction shots in each language.
