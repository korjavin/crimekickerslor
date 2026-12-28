---
tags: [film, series, working-doc]
canon: draft
status: active
---

# Film 4 — Working Document

## 2026-12-26 · Story only

| Who | Decision |
| --- | --- |
| Author | Explore three smaller stories with physical comedy, surprise and emotional weight. Each must work for a new viewer. No production before story approval. |
| Decided alone | Use [[Сериал — Часть 3]] and the second cut record in [[Film 3 — Working Document]]. The scene timing totals 7,119 frames and 86 recordings. The local master and SRT were missing. The dialogue page uses recording metadata. A frame sheet and playback check remain open. |
| Decided alone | Treat the scan and “Wrong item. Find him.” as the starting action. Keep the sender, the purpose of the search and the ninth note open. New robot behaviour and any new target in the pitches await author approval. |
| Decided alone | Compare three wants. Pho-boman wants to be in the picture, skate a metre unaided or share a meal with the lunch lady. Keep the pitches outside the vault during review. |

## Independent readings

Codex and Spark both suggested a fogged family picture. AGY and Codex both explored using the dragon shirt as a decoy. Moving the target onto another friend repeats Tiebi’s sacrifice. AGY’s tiny Tiebi under an oversized shirt is worth saving as a gag. Spark’s fourth chair and Codex’s hot meal for the lunch lady suggested asking who actually gets to sit down.

A fresh reader saw the three stories alone and chose the meal for the second plate and spare timer. The reader questioned the closed window, the return to unsafe ice and the courier’s intent. Decided alone to open the window, separate the rink from the pond and show the courier carrying the carton from the start. The voice in the recovered mug is a proposed hook. No identity assigned.

## 2026-12-26 · The skating lesson

- Author preferred B and requested discussion with Neon. Story approval remains open.
- Decided alone to test a promise to catch the pupil, a flinch repeated at the gate and Pho-boman deliberately letting the hunter see him. The hunter pulls both to shore. The proposed ending lets the teacher catch his pupil once and see him skate past the next day.
- A fresh reader lost the geography after “Here” and questioned the whistle. Keep the robot on the bank, introduce the interrupted lullaby early and let each person hold one side of the chair. Keep the final chair gag. The proposed signal carrying a recording and the robot’s grip on falling asleep need author review.

## 2026-12-26 · The apartment search

- Author established Budapest as the setting of the films and the location of GastroDefense. Recorded separately from facts stated on screen. No game events imported.
- Author replaced the skating lesson. Leave the boss out. After the mug reaches the hall, robots arrive by sea and up the Danube to find Pho-boman. They search homes systematically. The four flee together. The machines learn to open windows and refrigerators. Pho-boman slows down in the cold and needs his friends.
- Decided alone to test a single courtyard building as the centre of the chase. Outdoor air chills the rooms. Freezer drawers and their contents put the cold directly in Pho-boman’s path. The escape and the ending remain proposals.

- Decided alone after independent brainstorming to combine a warm refrigerator coil, hot potatoes and a three-step walk. The fresh reader understood the escape and singled out the beret between the potatoes. Show the catch against Pho-boman’s chest and the loose noodle before the tag. Added reversible door numbers to explain why the patrol passes. The prop, the neighbour, the flat and the tag are pitches only.

## 2026-12-26 · Courtyard review

- Author flagged the repeated Windman steam gag and the unresolved citywide search. Remove the gag and show the whole force leaving.
- Decided alone after separate Claude, AGY and Codex readings. All three extended the draft’s green door marker to Budapest. Reject the decoy dragon because the scan in part three also shows a face. Reject sending the search into another city.
- Proposed revision under review. The robots bring their own sign. A dog demonstrates the building recall. Pho-boman and Windman use the baking tray to slide the sentry onto the city pedal. A fresh reader followed the signal from the building to the city and understood the withdrawal. The sign system and the sentry playing after the credits are proposals only.

## 2026-12-26 · Storyboard

- Author approved [[Фильм 4 — Арка сюжета]] and requested an autonomous storyboard pass. The last story review closed without annotations.
- Decided alone to use “Three Steps” as a working title. The neighbour has a silver braid, maroon cardigan, pale blue mitts and Matilda’s voice. The street window faces the quay and the kitchen windows share a sloping gutter. The camera keeps the pedal on the right during the slide.
- Decided alone to let Pho-boman ask to stay for dinner. Leave the last kick silent. Retain the series title design after an early title sketch introduced strangers.
- The previous code version is tagged film-three. [[Film 4 — Scene List]] gives the comprehension checks. Source panels and dialogue live in board/shots_four.py, board/four_middle.py and board/four_climax.py in the code repository.

### Second storyboard cut · 2026-12-26

85 panels, 93 recorded English lines, eight original instrumental cues, 7,780 frames at 24 fps. The local viewing copy is `out/film4/Three-Steps.mp4` with selectable English captions. The illustrated reading copy is `panels.html`. The FilmCraft project is `board.fcproj`. Source revision `12188d0`. Nothing uploaded to YouTube.

- A fresh reader of the first half confused the neighbouring building with the whole city and lost Tiebi’s size. Show green 8 and 24, have Tiebi distinguish the buildings, and keep him tiny. Show the family in blankets at 408f.
- A second reader saw the full panel sequence and English lines without the story. They understood the city recall and the decision to keep Tiebi safe. They saw play after the credits, with no threat implied. Decided alone to keep that quiet ending.
- In the second cut move the board back to the river in 403h, make the falling peas clearly accidental and use “Between him and the pedal” for the tray. Check the tray path, the placement of the mitts, the sentry’s turn and the size of the city board again in 3D. Some drawings still vary in scale and shape.
- All 93 recordings matched their scheduled starts in the second mix. No black interval of 0.25 seconds or more detected. The viewing copy measures −20.2 LUFS with true peak −0.8 dBFS. These checks do not judge performances by ear. The final three panels begin at 5:12. Only the title cards have been animated in Blender.

### First 3D pass · 2026-12-26

- The author approved production after the second storyboard cut, requested a pause for disk cleanup and then resumed with lower priority for interactive work.
- Source revision `56ca883` stages scenes 401–413. Decided alone to render one part at a time with background scheduling, nice +15, three Blender threads and two encoding threads. Stream each frame into the encoder to limit temporary storage. The queue checks for 3 GB free before each new part.
- Run `python3 batch/four.py --check` from `film/` to count finished frames. Run `python3 batch/four.py` to resume missing parts and assemble the picture with the storyboard mix and English captions. The first two clips passed the frame count check. Visual review and final sound checks remain open.

### First 3D review copy · 2026-12-27

Source revision `b156302` includes the revised family and refrigerator action. All 42 parts rendered, 7,780 frames at 1080p24. The 324.166 s picture and 324.181 s mix passed the duration check. All 93 dialogue starts matched. No black intervals of 0.25 s or longer detected. Reviewed sampled keyframes including the potato after the credits. A full viewing with sound remains open.

The author requested local cleanup after upload. The project channel confirmed successful processing, unlisted visibility and English captions for [Part Four](https://youtu.be/WguziEyT2To). The API reports 5:25, so compare rounded duration with a one-second tolerance in future. Removed 864,589,567 bytes of local video and preview files including the master. Retained the mix, captions, timing, project and sources. Revisions require rendering the picture again.

### Author review · 2026-12-27

The author rejected the first cut. The search pattern and the spread of cold were hard to follow. Dialogue sounded clipped, music seemed absent, the scenes felt disconnected and the story lacked a surprise and a sustained joke. Check the stray arm at the peas, spring on the cuckoo, readable food, blanket silhouettes at 3:24, mitt construction and hands crossing carried objects.

- Checked the local mix against all eight music files. All are present. Timing checks missed the listening problem. Review a continuous conversation and music transitions by ear before another full render.
- Confirmed shot 408f runs from 3:20.67 to 3:24.67 and uses ellipsoids for blankets. The refrigerator shelves have repeated cartons. Inspect the extra arm in motion before assigning a cause.
- Decided alone to propose a pressure pedal and voluntary exposure. A fresh reader understood why Pho-boman shows himself and flagged the distance from the quay to the kitchen. Stage the choice on the quay. This changes the approved pedal rule and remains under review. No new production started.

### Second review · 2026-12-27

The author requested rigorous outside criticism and a short result. Claude, AGY and Codex independently flagged the reversible pedal. The guard can simply step back on. Claude proposed a frozen wedge, AGY proposed completing the literal search, and Codex proposed trapping a boot. Prefer testing the completed search because it explains the whole force leaving.

A fresh reader understood the voluntary appearance and laughed at the collar adjustment. They questioned how the patrol knew to use cold. Show the accidental peas freeze and a sharp partial scan before the signal spreads. Keep the sender and motive open. The photographic proof and removal of the pedal are proposals only. No production approval inferred.

### Dinner in transit · 2026-12-27

The author rejected the find versus bring distinction. The audience could not follow the cold, the appliances or the pedals in the actual film. Text comprehension did not predict screen comprehension. The first film has 30 subtitle cues of three words or fewer out of 90. The fourth has 71 out of 93. Restore a narrator who connects decisions and a recurring dinner theme.

Claude suggested freezing mid-sentence. Neon suggested the pot, four bowls and four carriers. Test a voluntary surrender that ends the search. One robot brings the empty crate. Four struggle to carry it back. Inside, the friends have started dinner. A fresh reader followed the interrupted line and the choice but read the tablecloth as concealment. Show teeth chattering and a failed attempt to close a window instead. This was a text test only.

A large wooden freight crate on a barge is a proposal, not established transport. Show the empty crate and route early. Block entry before packing, without phasing through steel or putting the group underwater. No new production or canon change approved.

### Dinner · 3D animatic · 2026-12-27

Author chose a voiced animatic made of actual 3D stills. Source revision `b3ce3be`. The current local review copy is `out/film4/dinner/Dinner.mp4`, 960×540, 4,523 frames at 24 fps, 3:08.46, with selectable English captions. The old public-facing review link still points to the earlier cut with pedals.

- The promise to eat together carries the story. The same voice take breaks at the first freeze and again in a separate line on the quay. The kitchen theme returns inside the freight crate. The search ends when the patrol collects Pho-boman. The destination remains open.
- A fresh reader saw the rendered stills and English lines in order, without the premise. They understood the search, his choice, the extra weight and the dinner. They lost the bathroom detour, saw a blue double during the carry, read a night-to-day cut through the window and needed the narrator to identify the potatoes. Decided alone to remove the detour, change the selected carry frames, match the daylight and show both potatoes close up.
- Rechecked the assembled file against all 78 selected shots and 38 voice segments. Picture and audio lengths match. This was a technical check. The fresh reader did not hear the mix or see the last changes. Full animation and upload remain outside this pass.

### Beyond dinner · proposed ending

The author wants a comic victory in this episode. Keep the dinner reveal and move it before loading. Claude proposed a walking box. The searchers would have to let it walk past. A fresh reader of a tablecloth trick expected the heroes to fall between the barge and the pier. Keep the pallet on the quay throughout.

Decided alone to test four floor catches and four spoons. Opening setup must show how the catches work. Leave the gangway and rear access visible when the friends slip in. Establish the porters pulling backwards on deck with a hatch behind them. A second reader understood the escape but challenged the porters' direction of travel and the entry. Proposed final gag after that reading: the empty shell lands over the porters. No changes to the approved animatic yet.

### The escape · 2026-12-27

The author requested a low-resolution review edit with the friends' shortcut. Local copy `out/film4/dinner/Dinner-escape.mp4`, 768×432, 234.5 s, selectable English captions. The earlier Dinner.mp4 is unchanged. Source revision `56029c8`. Use the extended edit and review scripts with `--escape`. No public release or full animation.

- Reprise Primm’s shortcut with an actual door. Tiebi takes the pot. The coat vanishes into the side hatch before Pho-boman enters alone. Four red bolts bind the shell to the pallet. Butter frees the stiff bolts. The freight crane lifts the shell onto the four porters. The meal stays on the quay.
- Verified all 123 picture samples and 49 voice segments against the assembled MP4. A fresh reader of only the final pages and corresponding English lines understood the entrance, extra dinner guests, butter, spoons, release and reversal. They missed the cause of the frost, which was introduced before the excerpt. Full-motion timing and audience listening remain to be tested.

### The heavy box and the school curtain · 2026-12-27

The author liked the new cut, asked for particular care with hands, butter and crate walls, and wanted a lead into the next story after the end card.

- Chose the school show from Part Five option D, “Solo”, provisionally. The girl asks Primm to go on stage with her. He is quite prepared to take on thirty robots. She says “Parents.” He jumps behind her. The question for the next film is who will help whom onto the stage. Avoid giving away the act. This choice does not settle Part Five.
- A fresh reader saw the first nine key poses with dialogue. They understood the parents joke but thought the pair were on stage already and could barely see Primm get scared. Moved them backstage and gave him a visible retreat before the peek. Keep this after the end card so the escape and the meal still close Part Four.
- The empty crate and the loaded one share a grip. Measured 144 hand positions for delivery and 636 for the failed solo lift and the four-robot lift. The minimum clearance to the crate envelope was 108.9 mm. The magnets stayed against the undersides of the rails. Check the lid, hatch, hoist and adjacent scenes again during full animation.
- Primm slides the dish along a clear strip of table. Across 144 poses, the closest hand vertex was 53 mm from the butter. The glove follows the rim within 1.6 mm during the push. In the spoon insert, lift before reaching across the dish. Check the wrist and sleeve bounds and use a side view to keep the air gap readable.
- A second fresh reader saw the new poses and dialogue. They identified the jump behind the girl and expected her to lead Primm on stage. Both readings used images and a transcript with sound cues. Neither was a listening test.

Review copy `out/film4/dinner/Dinner-pilot.mp4` runs 4:06.125 at 768×432. The tag starts at 3:52.29. The separate excerpts end in `-hands.mp4` and `-tag.mp4`. Source revision `e5928d1`. From the generator's film folder, use `bash batch/dinner_motion.sh delivery carry bolts pass tag` and `board/dinner_motion.py` with NumPy and the extended animatic present. The pilot has 12 distinct poses per second in moving shots on a 24 fps timeline. Other shots retain the board. Verified the edit against all 5,907 output frames and 54 voice segments. No new upload.

### Overnight Full HD render · 2026-12-27

The author approved rendering the pilot cut for a morning viewing. Preserve its 5,907 frames at 24 fps, dialogue, music and English subtitles. Render the moving shots at 1920×1080 with all source poses. Keep the two previous review edits.

- Animate the kitchen, the freeze and thaw, the chase, the shortcut, the lifting shell and the meal. Each friend now crosses the hatch on screen. The door closes after Pho-boman. In the 106 poses at the hatch, the minimum lateral arm clearances were 172 mm for Windman, 273 mm for Tiebi, 311 mm for Primm and 80 mm for Pho-boman.
- The clock bird has a spring attached to the case. Its length follows the bird on both the outward stroke and the recoil. Keep the shutters open on the first visit and close them after the search.
- Run the low-priority queue from the generator's film folder with Blender's Python and `batch/dinner_night.py`. It renders one take at a time, saves compressed video as it goes, waits below 4 GiB free, skips complete takes on restart and retries incomplete ones. Check the log at `out/film4/dinner/full/night.log`. Use `--check` to list completed takes. Run `batch/dinner_finish.py --test` for the synthetic assembly test.
- The assembly test caught a luma conversion on the raw video pipe. Explicit colour tags corrected it. The test passed with the same audio packets and 5,907 frames. A probe caught a missing frame in the crane recoil. Restored the original 18-frame timing.
- In the first kitchen probe a finger crossed the refrigerator door by 29 mm. Reorient the hand, follow the pull with planted feet and stop constraining the palm when it leaves the door's sweep. Checked all 186 robot poses by the window and refrigerator. The closest vertex stayed 3.8 mm from the door and 1 mm from the handle.
- Generator revision `35f00d0`. The two opening takes passed Full HD checks before the overnight queue continued. The assembly script writes `out/film4/dinner/Crime-Kickers-Part-Four.mp4` after verification and records the result in `full/verification.json`. Final viewing remains pending.

### 28 December 2026 · Full HD review and the courtyard cut

All 24 groups finished. Assembly verified 5,907 frames at 24 fps, 1920 × 1080, 246.125 seconds, the approved audio and English captions at 03:03. The author liked this cut and flagged one missing transition. The previous YouTube upload is a different edit.

At 02:20.750 the joined master cuts from frame 3377 (Pho-boman's helmet still beside Tiebi at the table) to 3378 (already facing the patrol outside). Checked the decoded frames and the source. The standing pose in `s4meal.py` never leaves the table. The first pose of `goodbye` in `s4shortcut.py` is stationary. “Found him” starts at 02:21.042. The choice cannot fit in seven frames.

Proposed insert, about four seconds. Keep the girl's window as the reason. Pho-boman looks back at her, turns away from Tiebi's offered hand and leaves the kitchen. Cut on movement to the street door. He steps into the patrol's path of his own accord and stops in the existing pose. Only then does the robot recognise him. Leave the pot with Tiebi. Match the return glance in the farewell. Reuse existing footage, extend the sound bed with footsteps and cold air, move downstream cues and captions together and verify the tag. Test the choice with a fresh viewer before a full-resolution insert. Assessment only. The reviewed master remains unchanged.

### The choice · 28 December 2026

The author approved showing Pho-boman leave to save the girl. Generator revision `04e5f83`. Preserve the 4:06 review master. From the generator's film directory use Blender's bundled Python with `batch/dinner_choice.py --render` for the two missing takes, then `batch/dinner_choice.py` for assembly with the existing Dinner sources. These commands produce a separate local cut. No dialogue was added.

| Incoming frame, zero based | Time | Action |
| --- | --- | --- |
| 3378 | 02:20.750 | Pho-boman looks up from the table towards the window. |
| 3400 | 02:21.667 | Return to the shivering child in her mother's arms. Tighter crop of 22 frames from the existing window take. |
| 3422 | 02:22.583 | Pho-boman turns away from the table and walks out of frame. |
| 3456 | 02:24.000 | He walks out of the doorway and stops in front of the patrol. The door closes behind him. |
| 3522 | 02:26.750 | Original recognition shot, matching the approach. “Found him” starts at 02:27.042. |
| 5719 | 03:58.292 | Original school invitation after the end card. |

The insert adds six seconds of wind, footsteps and a pause. A fresh AI viewer saw ordered images and lines without the premise. They described voluntary surrender to protect the girl. They could not tell the destination from the shorter excerpt ending on Tiebi with the pot. The 38-second local review excerpt includes the start of the escort.

Verified the local Choice master against all 6,051 source frames at 1920 × 1080 and 24 fps (4:12.125). Checked the final approach against the first recognition frame. All 63 embedded captions retain their text and expected timings. The master contains the exact new AAC mix. Compared with the older mix, re-encoding changed the waveform slightly, most noticeably in measurements of the first second (correlation 0.977, RMS difference 0.000725). Measured zero sample offset there and at four points after the insert including the tag. No listening test or new upload.

### Choice review upload · 28 December 2026

Uploaded [Crime Kickers — Part Four](https://youtu.be/O1fmBUa0hf0) to @crimekickers for review. YouTube confirmed unlisted visibility, successful processing, English captions and a rounded duration of 4:13 (source 4:12.125). The six-second change starts at 2:20.750. The previous upload remains untouched. Per the author's cleanup request, removed 800,968,132 bytes of local video, render frames and previews, including the master. Retained the edit plans, audio, subtitles, source and verification reports. Rebuilding locally requires rerendering the Dinner takes before the Choice inserts.

### Review corrections · 28 December 2026

The author saw a jump during unloading and a mismatch between narration, Tiebi's face and his invitation. The upload could not be decoded locally for comparison. Using the retained Choice mix, `film/batch/dinner_sync.py` found all 54 dialogue entrances at the intended frames, including both halves of each interrupted line. An artificial one-frame slip was detected. This checks audio placement only.

- 00:16.042. The previous camera reversed at frame 37 of the delivery, while the crate was descending. Stay on the handle side from pickup to rest. The revised 72-frame take passed all 144 hand contact checks.
- 00:28.500. Key the mouth at rest before each line so a listening character does not inherit the first speech shape during narration.
- 00:34.208. Time Tiebi's mouth to the recorded syllables and pauses. Show the group on “All four of us”, then Tiebi with his guest until “guest” is finished. Reserve the silent reaction for the end.
- 03:12.583. Stay with Tiebi for the butter request before cutting to the plate. Keep the existing voices and timecodes.

The YouTube link above still points to the version that prompted these notes.

Local review excerpt `out/film4/dinner/qc-choice/Part-Four-Review.mp4` covers Choice frames 314–1037, 724 frames at 24 fps, 640 × 360. Both tracks last 30.167 seconds. The five recorded entrances measured on the decoded excerpt match the intended frame. Checked consecutive frames for the start and pause of “Tonight”, the reaction and the camera direction during unloading. Separately inspected eight stills around the butter request. The rest of the film has not been rebuilt. No listening test.

### Corrected review upload · 28 December 2026

[Crime Kickers — Part Four](https://youtu.be/AvidRO2Ri9o) is the current unlisted review copy on @crimekickers. The full 1920 × 1080 master has 6,051 frames at 24 fps (4:12.125). All frames matched the edit within encoding tolerance. The decoded master matched all 54 dialogue entrances. Inspected selected frames of the delivery, invitation, rescue, butter request and school tag. No listening test of YouTube playback.

YouTube confirmed successful HD processing, duration 4:13 and a serving English caption track. After these checks, the author’s one-time exception to the no-deletion rule was applied only to O1fmBUa0hf0. The API returned only AvidRO2Ri9o when both IDs were queried again. Removed the intermediate render files and superseded assembly.
