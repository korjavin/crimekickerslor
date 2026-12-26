---
tags: [film, series, working-doc]
canon: draft
status: active
---

# Film 3 — Working Document

[[Фильм 3 — Арка сюжета]] · [[Film 3 — Scene List]]

## Decision log

| Date | Who | Decision |
| --- | --- | --- |
| 2026-12-26 | Author | Primm and Windman reunite to fool the robots, separate and agree to do it sparingly. |
| 2026-12-26 | Author | Keep Tiebi’s capture while saving Pho-boman. Make the merger and the identity of the carrier clear immediately. Continue after the revised scenes 4 and 5. |
| 2026-12-26 | Decided alone | Carry the blue light through the handoff. Show the thermos thawing Pho-boman. Use a gap in the lid for the finger so the rescue requires no phasing near steel. Replace the callback to mind reading with “Two mouths. Finally.” |

## Before the board

Keep the first feeling of coming home. Let loss of control arrive only after the successful handoff. Leave the source of the spark and the ninth note open. The cup count is a closing joke. No new identity or motive is established.

Check the release of each grip, the visible transfer of ITEM and the return trip along the pier. Test the merger with a viewer who has never read the story. Film two is tagged in the code repository.

## Storyboard v1 · 2026-12-26

| Date | Who | Decision |
| --- | --- | --- |
| 2026-12-26 | Author | Proceed to the voiced storyboard. Keep the opening as heard in the six-panel preview. |
| 2026-12-26 | Decided alone | Give the rescued mug a red dragon, carry cyan through the merger, and show Tiebi wrapping the label around the finger in a separate close-up (307ca). Windman and Primm take turns saying “It’s us!” and “Both of us.” |

The first cut runs 5,874 frames at 24 fps with 56 panels, 63 recorded lines and nine original instrumental cues. The end card precedes the delivery in the hall. Source files are in the code repository under `film/board/shots_three.py` and `film/board/audio_three.py`. Run `python3 board/make.py three` from `film/` for the board. The local viewing copy is `out/film3/review.mp4`.

The full board is under review. Helium received only seven contact sheets and the numbered lines. Check in particular whether the fourth step and the transfer of the label read without explanation. In 3D keep the carton scale and the number of waiting robots consistent across cuts.

## Storyboard v2 · 2026-12-26

| Date | Who | Decision |
| --- | --- | --- |
| 2026-12-26 | Author | Rework the chain of events after the rescue. Act on review comments directly. |
| 2026-12-26 | Decided alone, after Helium’s review | Show the robot fighting its own wrist, then give Primm two taps to answer Tiebi. Show the machine lifting Tiebi out, the soup memory, the split, the labelled finger and the last carrier returning from the ramp. |
| 2026-12-26 | Decided alone, after a fresh viewer | Keep a single carton in the relay and isolate the incoming spark from the gull. Leave “One of four” open to both readings. |

75 panels, 88 spoken lines, 7,993 frames at 24 fps. The local review file is `out/film3/review-v2.mp4`. Start at 2:04 for the return to shore. The second viewer saw the panels and dialogue without the plot. They understood the loss of control, the exchange of labels and the role of the soup. Three early panels were redrawn after that reading. The box is small enough to make the attempt to sit in it funny. Keep the same size in the final animation.

## Storyboard v3 and first 3D pass · 2026-12-26

| Date | Who | Decision |
| --- | --- | --- |
| 2026-12-26 | Author | The third minute dragged and the hook was unclear. Proceed with production while the author is away, making and logging decisions for later review. |
| 2026-12-26 | Decided alone | Shorten the box sequence by 29 seconds. Keep both taps, remove the explanation of the plan and the repeated “Item.” Let the audience see the switch before the robot does. |
| 2026-12-26 | Decided alone | Replace “One of four” with “Wrong item.” The scanner matches the dragon on the cup to Pho-boman. “Find him.” This proposes a target for part four, without identifying the sender or explaining the ninth note. Review this direction with the author. |
| 2026-12-26 | Decided alone | In 3D the mug carries a navy panel with the actual shirt artwork. Cut from the projection to the real shirt. Leave Pho-boman’s hands empty here so the new spark reads. |
| 2026-12-26 | Decided alone | Use the existing kit and 24 fps voices. Render full size after checking poses at half size. Overlap the pilot and other scenes to use the available time. Keep all review clips local. |

The third animatic runs 7,335 frames (5:05.625). The changed rescue begins at 2:10 and the hook at 4:51. The local review copy is `out/film3/review-v3.mp4`. Work, packed frames, sheets and full-size scene clips are under `out/film3/render/` in the code repository.

## Production decisions · 2026-12-26

| Scene | Decision made during the author's absence | Check on return |
| --- | --- | --- |
| 301–303 | Keep one carton in view through the relay. The new route appears on a dark display in blue. Let the audience see the bootprints before the handoff. | Can you follow the same package from the shore to the boat? |
| 304–305 | Light travels from the touching fingers. Build the carrier from the boots up, then keep the blue visor as a way to follow our pair among identical machines. | Does the reunion feel good before the machine takes over? |
| 306–307 | Rest the carton on the snowy parapet. Give both answering taps to the left index finger. Inside, show the shirt and peel ITEM in close-up. Outside, the carrier sees its own labelled finger. | Are the two taps and the switch clear at normal speed? |
| 308–309 | Separate the soup memory from the present. Have Primm slide the label off the finger like a ring. Pho-boman still holds the dragon mug as it changes hands. | Does the shortened rescue hold your attention? |
| 310 | Primm shuffles twice towards Windman on the bench. Both hold the cup for a beat before Primm lets go. I moved them closer after the first pose test left a gap. | Does the last handoff answer the first? |
| 311 | Match the projected shirt to the shirt on the pier, then pull back until we see Pho-boman and the spark. | Is “Find him” the direction you want for part four? |

All scenes now have Blender scripts. The source for this pass is `098a004` in the code repository. Two workers render the scenes at 1920 × 1080. The closing scene was rendered early so the new hook can be reviewed on its own in `out/film3/render/out/s311_full.mp4`. Nothing has been published.

Watch for sliding feet during the turn in 305, fingers intersecting the lid in 306, and the ladle and glove in 308. The sampled poses cannot settle those questions. Music continues across the cuts into 302 and 309. The joiner now translates a fade's end frame as well as its start when a cue begins partway through a scene. The end card uses the third film's own closing cue.

### First sound check

The temporary edit in `out/film3/early/film.mp4` uses pose tests between finished scenes. It is for timing and sound. Two early shots (301b and 301d) initially use neighbouring poses. The full render has its own animation for each shot. In the first mix, the march covered the count in 305 and a line in 306. I reduced the march gain from 0.48 to 0.10. The next local check matched all 87 voice files at the planned times and produced 89 subtitle cues. These are signal measurements. They do not establish how the performance sounds to a listener. Code revision `0f76711`.

The final assembly waits for twelve clips, twenty packed parts and a total of 7,335 frames. The intended review files are `out/film3/render/out/film.mp4` and `film.srt`. Check the completed mix separately.

## Full 3D review cut · 2026-12-26

Open `out/film3/render/out/film.mp4` in the code repository with the adjacent `film.srt`. This replaces the hybrid preview for review. Both streams last 305.625 seconds. The film has 7,335 frames at 24 fps, 1920 × 1080. The closing scene begins at 4:50.625. No upload.

### What the picture shows

| Start | Picture check |
| --- | --- |
| 0:04 | The mug leaves the wall, Pho-boman follows it and the spark hits the nearest lid. |
| 0:25 | Tiebi gets between the hand and Pho-boman. A close-up shows the palm lifting from ITEM on his back. The newly small Tiebi goes into the open box. |
| 0:48 | Primm loses the box twice. The robots wait for the next carrier. The robot below the pier is easiest to recognise on its return. |
| 1:24 | The hands meet, then both faces share one outline. Only the cyan carrier remains. |
| 1:47 | A carrier hands the box to the pair. Four prints lead back across the snow. |
| 2:10 | The visor changes colour. One hand tries to restrain the other as it puts Tiebi back. Check the lid and the grip in motion. |
| 2:43 | The answering finger reaches inside. ITEM moves from the shirt to the finger. The robot opens the box and lifts Tiebi out. |
| 2:59 | The sepia memory precedes the second pour. Two friends land beside the box. Primm raises his marked finger. |
| 3:56 | The last carrier takes the mug and walks into the water. A later shot of all four on the pier confirms the escape. |
| 4:21 | Primm moves closer. Both hands touch the same cup. The exceptions to their promise depend on the dialogue. |
| 4:51 | The dragon leads to the image of Pho-boman and the cut to his real shirt. The sender remains unknown. |

### Viewer and technical checks

A fresh viewer saw a still every 1.5 seconds and the subtitles. They understood the merger, takeover, label switch, soup, cup and new target. They missed the initial transfer of ITEM and the thaw. I checked the palm releasing the sticker at 0:32 and Windman handing over the steaming thermos at 1:10 in the full cut. I kept both shots. The viewer understood “Under” only when the carrier resurfaced. I left that delayed recognition in place. Tiebi puts his shirt back on off camera while the robot inspects its finger. This is the one wardrobe gap to watch at 2:51–2:59.

All 87 dialogue recordings matched near their planned times. There are 89 subtitle cues. Speech recognition flagged six lines containing character names at 0:14, 0:29, 1:37, 2:37, 3:06 and 3:42. The waveforms are present. Please listen for the names on playback. Some quiet effects did not match clearly against the mix. Integrated loudness is −18.1 LUFS and peak is −0.6 dBFS. No black frames or detected silence. I reviewed all 26 flagged changes against their neighbours and found no stray shot. I inspected sampled frames and measured audio. I could not judge continuous movement or listen to the performances.

### YouTube review · 2026-12-26

At the author’s request I uploaded “Crime Kickers — Part Three” as unlisted. YouTube confirmed processing succeeded and English captions are available. The viewing link stays in the author’s chat.

## Second 3D cut · 2026-12-26

The author flagged five sequences in the first YouTube review. These are the new viewing times. The original review remains available. The new master lives in `out/film3/cut2/out/`.

| Time | Change |
| --- | --- |
| 0:32–0:48 | The sticker follows the magnet. Primm reaches for the near edge of the label. His glove briefly covers the beret as Tiebi shrinks out of reach. The robot lowers Tiebi feet first, withdraws its fingers, folds the flaps in pairs and takes the carton by its sides. |
| 0:48–1:01 | Primm stays on the snow. The carrier takes the box and walks past him. The second carrier takes the weight before the first releases it. Windman scans the departing robot. Removed the second chase and “Three steps.” The later count to four stays. |
| 2:47–2:52 | Tiebi takes hold of the lowered fingers. He swings clear of the rim before the robot sets him down. The hand moves up before retracting. |
| 3:47–3:51 | The shot opens on the same pair on the ground. Primm gets up as Pho-boman comes around Windman with the cup. The camera follows them into the close-up. |
| 4:12–4:33 | Turn the handle towards Primm. Tie the cup to his grip until Windman has his palm under the base. Both hands agree on the position of the cup at the changeover. |

The cut removes 216 frames, nine seconds. The scene changes are in `4454e36`. Mixing restored RGB frames with new RGBA frames caused FFmpeg to restart the audio at image format changes. Revision `1949121` separates the audio and video filters. The shortened relay uses a new mix of the existing recordings. The other previously mixed scenes with the same duration retain their approved sound.

The second cut runs 7,119 frames at 24 fps. Picture and audio each last 296.625 seconds. All 86 dialogue files matched and produced 88 subtitle cues. The check found no black frames or silent gaps. I inspected the 27 flagged changes against adjacent frames and saw no stray frame. A continuous playback review is still useful for the hand contacts. YouTube confirmed processing and English captions on the new unlisted upload.
