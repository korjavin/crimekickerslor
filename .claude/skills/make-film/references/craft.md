# Craft: how things are done, and the traps

Paths are inside `crimekickersgen/film/`. The docstring at the top of each file is its manual: read it first.

## Files

| File | For |
| --- | --- |
| `kit.py` | stage, sun, camera, shapes, comic look, ink outline, `Hero`, `Face` |
| `motion.py`, `mocap.py`, `hands.py` | standing, touching, speaking, blinking; recorded walks and runs (`moves/`); fingers |
| `scene.py`, `scenes/s09_common.py`, `scenes/s07_people.py` | cuts, keys, rendering; walking from A to B (`Stroll`); looking at a point, moods, sitting |
| `fx.py`, `spark.py`, `things.py` | steam, wind, soup, frost, phasing, snow; the signal; hand props and stickers |
| `voice.py`, `sfx.py`, `music.py`, `picture.py` | ElevenLabs; each result is made once and kept |
| `sheet.py`, `faces.py`, `set_view.py` | a hero from all sides; heads and hands close; a place |
| `batch/` | render queue, stills in one sheet, redo of single frames |
| `mix.py`, `join.py`, `film.py` | frames + sounds → part; parts → scene; scenes → film |
| `subtitles.py`, `sound_places.py`, `check.py`, `lines.py`, `youtube.py` | after the film is joined |
| `tune.py`, `scenes/two_common.py` | the boss's tune in four kinds; helpers shared by the scenes of film two |
| `cut.py` | editing through FilmCraft, used for the storyboard. Never overwrite a `.fcproj` the author may have changed |

Command for a scene: `blender -b --python-exit-code 1 --python scenes/x.py -- <out dir> [part] [half] [first-last | frame frame …]`.

## Pattern of a scene file

1. `C = dict(shot=first frame, …, stop=last)`: the cuts. Measure the voice lines first and fit the cuts to them. Two lines never overlap.
2. Build the place, heroes, props, then effects.
3. One loop over the frames: pose every hero, key the props, key the camera with `shot()`. Everything is keyed on every frame.
4. After the loop: `primm.coat`, mouths (`motion.speak`), blinks, faces.
5. `sounds = [(name, frame, loudness[, last frame]), …]`, `jumps(…)`, `render(…)`.

Without `jumps()` a cut becomes a glide. A scene must render in frame ranges and as single stills with the same result: nothing may depend on the frame before, except inside one simulated span.

## Space
- Metres. A hero faces local −Y, the hero's left is +X, feet at z = 0. Turned by θ about z, −Y becomes (sin θ, −cos θ).
- `motion.touch` takes the point in the **hero's own space**. If the body is moved by `root`, add that.
- Tiebi is 1.8 m, the daughter 1.25 m, the robot about 2.2 m and wide. Check doors, chairs and paths for the widest hero before animating.

## Movement
- Computed walks look like robots. Use recorded ones: `104_19` walk (steady from 1.3 to 5.6 s, also backwards), `19_08` standing and talking, `09_01` and `16_35` run. `Move.on` / `cycle` make them endless; without that the hero freezes at the end of the recording.
- `motion.planted` keeps the feet in place when the body bends. Arms too short to reach: bend the knees or move the chair, do not stretch.
- Look first, then move. Breathe, blink, let eyes and head follow. Nobody stands frozen.
- A low tunnel means a crawl on hands and knees. A stiff upright walk pushed into it looked wrong.
- Footsteps: at least 6 to 8 frames apart, or every step sounds twice.

## Hands and props
- The author sees hands first. Take a close still for every contact.
- A prop lies wrong in the hand: turn the prop (`matrix_basis`), not the arm.
- For a tool that must hit a target (ladle, pointer), correct the hand in a short loop until the tip is there (see `cook_at` in `s16_front.py`).
- When a thing changes hands, show the moment: both hold it, then one lets go.
- Left and right hands were once swapped in an approved clip. On a hanging arm the thumb points forward.

## Faces
- Mouth, brows and eyes are drawings that cling to the head. New shape keys start at 1: set them to 0.
- Dark scenes: the face must stay readable. Give it a lamp.

## Cloth
- `primm.coat(lad, first, last)` once per shot, after the poses. It is made for **standing and walking**. Lying on the back it flips over the face for single frames.
  Cure in `s10_two.py`: simulate until the feet slip, blend to one good pose, keep it, and assert that no bone turns too far between two frames.
- The cook's dress also works only for standing and walking.
- Any simulated or solved thing in an unusual pose (lying, upside down, carried): check **every** frame, not a sample.

## Light and picture
- All light comes from lamps; the sky lights nothing. Shadows have one hard clean edge. No dots or half-tone: the author read them as pixel faults.
- Shadows between things that nearly touch are ragged at any size. The one cure is `kit.clean_light`; read its docstring. Do not use the older separate cures of single heroes in new scenes.
- "Shadow buffer full" in the log means missing shadows. `kit.stage` already gives 1024 MB.
- No two surfaces in one plane, nothing thinner than its ink line.
- `street.build` asserts the night of the stage: change `street.LOOK[...]` before `kit.stage`.
- Text in the picture: made by code, large, few words, and only what the story needs.

- A dark scene needs few lights with a reason. A torch beam must end on something: a pool of light on the floor or a box.
- Two shots with nearly the same camera look like a mistake: cut one.

## Effects
- Puffs of steam near people are about 0.45 to 0.7 m. At 1.5 m they look like boulders.
- Order: place, heroes, `primm.coat` / `windman.hold`, then effects, `Sight` last. Set the render size before `Phase` and `Sight`. `Burst.at` takes an age from 0 to 1 only: clamp it.
- An effect that changes the place (soup on the floor) must stay in the next shots. It vanished at a cut once.
- A flash that turns the whole picture black for a moment was taken for a fault. Avoid it.

## Several heroes in one scene
- Names of Blender objects clash. `kit.Hero` renames the parts of earlier heroes; never look an object up by a bare name after the build.
- Build Primm before the daughter: the other order has crashed, and nobody found out why.

## Sound
- Voice 1.0, music about .30, heavy robot steps about .45. A flood or a crowd masks short words: lower it under the line.
- `film.py` brings each scene to −18 LUFS and lays quiet room air under everything, because full silence sounds like a fault.
- ffmpeg can put the sounds of one clip many seconds off without an error. Run `sound_places.py` after every join.
- Music goes on over neighbouring parts and ends where the next piece begins (`join.py`); this works by the `/music/` in the name.
- ElevenLabs: at most two pieces of music at once; 409 on parallel voice requests: repeat; its filter blocks danger to children: change the words. Reference sheets with three views produce three people: crop to one view.

## Continuity
Keep a list per scene and check it across cuts: clothes, stickers, badge, swords, who holds what, where the box stands, time of day, weather. Faults of film one: swords that came back by themselves, a box that moved between stage and floor, night followed by sunset.

## Machine and shell
- **Two** Blenders render at once; a third makes all of them slower (16 GB of memory). Stills of agents wait for a slot in `batch/still.sh`. Count: `pgrep -f "MacOS/Blender -b" | wc -l` (capital B). `film.py` waits by itself.
- `check.py` reports jumps at a spinning fan, snow, sparks, a fast ladle and wind. Look, then ignore them.
- Stills of one part need at least one frame of every shot in it, or `jumps()` stops the script.
- `film.py` renders a clip again when its script is newer. Script changed after the render without changing the picture: `touch` the clip, but only if its frames are complete.
- System python3 has no numpy or pillow: use Blender's own Python, or `uv run --no-project --with numpy --with pillow python x.py`.
- zsh: a glob without a match is an error. The shell goes back to the vault after each call: `cd` in every command.
- Split long work into parallel parts and run it in the background. Wait for the notice; never read `tasks/*.output` by wildcard (a file once grew to 5 GB by reading itself).
- Scratch folders can vanish. What the next film needs goes into the repo.
- To show a hero in the author's own Blender: hide the helper meshes (`.still`, `.caster`, `.ink`).
