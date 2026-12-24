---
aliases: [Film Production Plan, Production Plan]
tags: [film, production, working-doc]
canon: draft
status: active
---

# Film — Production Plan

*Proposal, 2026-12-24. Story: [[Film — Working Document]] · [[Film — Scene List]].*

## Principle

AI draws each thing **once**; code moves it. A hero is always the same set of picture parts,
so his look cannot drift. No generated video of characters.

**Look.** 3D characters with a comic-book finish, chosen by the author on 2026-12-24
(`crimekickersgen/film/styles/4-toon3d.png`).

## Tools, checked 2026-12-24

- **Blender 5.3.1 driven by Python** is the renderer; we do not write our own. It already has
  camera, bones, depth and effects, and the truck and the unit can be 3D if needed.
- **Speed:** the walk test took 0.47 s per 1080p frame on this Mac (M4), so 25:45 at 24 fps
  (about 37,000 frames) is roughly five hours, one scene at a time.
- **ElevenLabs:** plan is now Pro, and the API answers for images, video, speech and
  sound. About 1.1 million credits are left until 2027-01-14. A 2K image costs about
  275 credits. The key is in stash; never write it to a file.
- **Images:** GPT Image, Gemini and Seedream models accept reference pictures.
- **Video:** Veo 3.1, Seedance 2 and 2.5, Aurora. Not needed, except perhaps for effects
  such as steam or fire.
- **3D models:** built by our own code, free. Fallback if a hero cannot be done well: Tripo,
  about $0.40 per model from a picture, from $1 (price read on 2026-12-24).
- **Speech:** returned with the time of every character, which is enough to move mouths.

## Pipeline

1. **Assets.** One approved reference picture per hero → 3D model → skeleton.
   Backgrounds and props are single pictures.
2. **Sound.** Each line and effect is generated once and stored on disk.
3. **Scene file.** Who is where, what he does and says, what the camera does.
4. **Render.** Line lengths set the timing; Blender draws the frames.
5. **Assembly.** `ffmpeg` joins picture and sound. Changing a scene redraws only that scene.

Code goes to the sibling repo `crimekickersgen`, folder `film/`. This vault keeps the story.

## Heroes as 3D models

One approved picture per hero (front, side, back, arms apart) → one 3D model → skeleton →
comic finish in Blender (light in steps, ink outline, halftone). Every shot uses that same
model. Mouths and eyes are separate shapes; Pho-boman has a noodle face instead of a mouth.
Tiebi's size change is simply scale.

## The kit (`crimekickersgen/film/`)

| File | What it does |
| --- | --- |
| `kit.py` | Shared by all heroes and films: shapes, comic look, outline, face, skeleton, camera |
| `motion.py` | Shared motions: standing, walking, speech, blinking, blending between them |
| `mocap.py`, `moves/` | Recorded movement of real people (CMU database, free for commercial use; credit text in `moves/README.md`) put on our heroes |
| `faces.py` | Close-ups of a hero's head for checking |
| `heroes/<name>.py` | One hero: only measurements, colours and face shapes |
| `voice.py` | One line of speech from ElevenLabs, kept on disk with letter times |
| `sheet.py` | Renders a hero from all sides for approval |
| `show.py` | Shows pictures and clips to the author with buttons |
| `test_walk.py` | The first test: walk, stop, turn, speak |

## Pilot

1. Tiebi's pictures. *Author approves.*
2. Model, skeleton, five-second walk. *Author approves.*
3. The unit, the security desk, the voices.
4. Scene 4, "T-04", about one minute. *Author decides for the whole film.*

**Stop rule.** If the walk looks wrong, change the approach before making more.

## Risks

- **The model may lose the look** when a picture becomes 3D, above all the face.
- **Clothes and long coats** (Primm) bend badly on a simple skeleton.
- **Acting** has to be built by hand or from ready-made motions; fights are the most work.
