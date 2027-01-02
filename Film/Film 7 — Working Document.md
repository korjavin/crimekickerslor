# Film 7 · Working document

## 2027-01-01 · Story direction

- The author chose A, the tram and dinner story. The working title and revised treatment are open for review.
- The owner of GastroDefense is the elderly father of the former Budapest branch director. He dispatches Searcher from the US. The swarm is released only after landing in Budapest.
- The author questioned the scarf. It is absent from Pho-boman's established outfit. Decided alone for review: remove it and let the cold catch up with him as he covers the retreat.
- Use agterm's built-in document review for comments. Await story approval before production.

[[Фильм 7 — Арка сюжета]]

## 2027-01-01 · Story approved

The author submitted “Pretty good, go forward with it” on the revised tram treatment. Proceed to [[Film 7 — Scene List]]. For future rounds use `agtermctl review open FILE --wait` and collect the result before ending the turn. If interrupted, resume with `agtermctl review result ID --wait`. Cancellation leaves approval open.

## 2027-01-01 · First sound board

- The author saw a still frame only when the invitation was embedded in a rendered review. Use native reviews for written feedback. For motion, use the local agterm HTML player with a separate MP4, transport controls, chapter buttons and timestamped notes. The author played the 26-second trial and submitted “that's ok”. This covers the trial only.
- From the generator's film directory run `python3 board/seven.py art`, `python3 board/seven.py speech`, `python3 board/seven_sound.py`, then `python3 board/seven_mix.py`. Add `preview` to the last command for the invitation alone. Stills, speech, the four original music cues and effects stay under out/film7/board. The Part Six master supplies the actual lead-in and grey replay.
- From out/film7/board run `agtermctl session overlay open --html "$PWD/seven.html" --cwd "$PWD" --js --target "$AGTERM_SESSION_ID" --block`. Keep the job alive, read the returned value on submit and distinguish dismissal from approval.
- The first fresh viewer understood the pigeon joke but saw the scout lower his arm before permission. Decided alone: hold the lamp pose through Windman's line and reframe the pigeon. Background geography and weather still vary between drawings.
- Full first pass, 194.71 seconds. A new viewer retold the tram rescue, replacement and second bowl from sampled pictures and dialogue. They missed the original order, the father's identity, the arrival of Tiebi and Primm, and which way Pho-boman crossed the threshold until the next cut. They thought the factory already had copies.
- Decided alone for the second pass: clarify the earlier order and the father in narration, show friends at the shelter and both sides of the doorway, and end on one amber chip and bare blanks. Local second pass seven-v2.mp4 has 60 beats, 4931 frames at 24 fps. The matching HTML is seven-v2.html. Searcher, the aircraft, the tram and all generated background characters remain provisional. Keep the owner concealed. No production animation or release yet.
- A third viewer checked only the revised passages and correctly retold the order, parentage, rescue and planned production run. Open for staging: make the scout and Pho-boman unmistakable in the replay. Keep the two seated friends in place when cutting in to Windman sensing the dust.

## 2027-01-01 · Approved cut and series card

The author approved the first full board for editing with one change. Restore the earlier animated end card and document it in make-film. Leave Part Six intact. Use the reviewed 194.708 s edit, not the experimental second pass. Keep the blind-viewer staging notes for production.

Run Blender from the generator root with `blender -b --python film/scenes/s17_card.py -- out/film7/end7 end7` before building the board. The local corrected copy is out/film7/board/seven-card.mp4. Only the 72 coded frames 4073–4144 changed. Audio matches. See board/Review.md for cut checks and open geometry coverage. The short comparison and Searcher turnaround are in out/film7/design.html.

## 2027-01-01 · Searcher

The author approved the charcoal six-legged machine with a white vertical scanner and red upper hatch. Local reference out/film7/searcher.png. The rigid IK model and 144-frame walk test are in heroes/searcher.py and scenes/seven_searcher.py in the generator. Walks 1.8 m, stops and opens its hatch. Decided alone: a 0.6 m stride with alternating groups of three supporting legs. Check the model and gait separately from the design. Local review out/film7/walk/model.html and walk-test.mp4. At least three planted feet on every frame with no measured stance drift. The actor detector handles humanoids only, so hinge and shell clearances remain visual checks.

## 2027-01-01 · Pilot

The Searcher model and gait were approved in agterm. The earlier turn ended while the command was pending. Its completed result was recovered on the next turn. No second approval is needed.

Decided alone: test the eight seconds spanning inside and closed from the tram interior. Both characters remain visible as the doors separate them. The initial check found the helmet port intersecting the sliding door at frame 110 by 13.4 mm. Shifted the door plane 60 mm towards the platform so the feet stay planted. The second pass covers the robot barrel, shirt and both door assemblies across all 192 frames. No hits reported. Mesh contact between robot fingers and the sleeve remains a visual check.

The author approved the eight-second pilot through the player. The command returned a submitted result. Assemble the approved insert with `python3 board/seven_mix.py edit` in film. This writes seven-edit.mp4 alongside the board without overwriting the reviewed cut.

The author requested Mac notifications whenever a decision is needed. Use agterm desktop notifications immediately after opening the review and keep waiting for the actual reply.

## 2027-01-02 · Full-size production

Started the 1920 × 1080 edit at 24 fps. The frame counts come from the approved seven-card.list. The 192-frame threshold and 336-frame cafe are contiguous takes with the same total length as their board sections. Rendering code lives in film/scenes/seven_*.py. Local output stays in out/film7/render. From film, batch/seven_run.py accepts existing, base, invite, stop or individual take names. Limit simultaneous Blender processes to two. Use batch/seven_check.py for progress and geometry findings, then batch/seven_run.py join only after all shots and reports have been inspected. The first dinner pose flagged an elbow hit, so move the gesture to the camera side and recheck. The trial is retained under out/film7/revisions.

## 2027-01-02 · Full edit for author review

All 53 shots assembled into out/film7/render/Part-Seven.mp4 (4673 frames at 24 fps, 194.708 s). The steam shot was rendered again after fixing the vector addition. Four street shots use revised arm poses. The local player also offers Part-Seven-ru.mp4 and Part-Seven-de.mp4. Language assets live under languages/Crime-Kickers-07-local-card-{de,ru}.{m4a,srt} in the generator workspace.

Full decode passed. No black frames. English speech recognition missed only effect labels. The three mixes measure −20.6, −20.6 and −20.2 LUFS (EN, RU, DE). These were automated checks and sampled visual review. No full listening pass. The viewer reading English captions understood the rescue, second bowl and plan to replicate the chip. They questioned what counted as disobedience in the opening and who gave the last order.

The full edit is awaiting the author's review in agterm. No upload.

## 2027-01-02 · Second cut

The player returned nine notes. Re-rendered 20 shots with unchanged timing. Father now looks up from the Budapest family photo. Windman stays left while Pho-boman enters right. The spider walks on the rim. Primm lowers a shelter shutter. The ice holds both boots together through the lift. Twelve articulated spiders replace the dark specks at the boots. Spiders scatter as the camera moves in to reveal the red scanner pursuing Pho-boman. Searcher is absent from that shot. A recessed furnace with moving molten metal and hazard stripes makes the threat to the chip visible.

Full decode, captions, audio duration and cut sheets checked again. The geometry audit flags possible contact around Primm's grip on the shutter in addition to the earlier warnings. The three previews have 4673 frames each. The localized covers are in Covers/07-EN.jpg, 07-DE.jpg and 07-RU.jpg. Use film/batch/seven_preview.py after joining for review copies and the player. Author review opened in agterm.

## 2027-01-02 · Third cut

The author requested the Budapest freeze, an explicit dedication of the second bowl, and a more authoritative final order. Restored the Part Four Frost effect with 24 icicles and the same 0.82 peak. Re-rendered the freeze, farewell, lift and tram including the thaw, plus the cafe with new speech timing. The new lines are “One more for my friend, please.” and “Run a trial. Make more like this one.” Updated the two dubs and all three subtitle tracks. The 4673-frame timeline is unchanged. The English speech check found all spoken lines. The author can review the performances in the local player.

## 2027-01-02 · Fourth cut

The shutter left an open path around it. Replaced that insert with a close view of Primm brushing five spiders off the scout's chest as they approach the seam below his head. Checked the hand pass on frames 29–39 and compared the three audio streams against cut three. All are unchanged. The full edit decoded successfully.

## 2027-01-02 · Fifth cut

The author asked for a distinctive power in the rescue. Since steel blocks Primm's ability to phase, he uses a sword. Windman's gust catches the five spiders as they come off the armour. The blade reaches the spiders on frames 28–30 of the insert. Rechecked the full decode, audio identity across all languages and three covers.

## 2027-01-02 · Author approval

The author explicitly approved cut five after the empty player submission. English master and local RU/DE previews are in out/film7/render. A fresh viewer using captions and samples understood the rescue, renewed pursuit, empty place and chip replication. They noted the slight lead on “He got off” and could not identify the final speaker from the pictures alone. No further changes. No upload.
