# Crime Kickers — Reddit Launch Kit (`r/CrimeKickers`)

English-language subreddit kit prepared on 2 January 2027.
All YouTube links below were verified **public** on 2 January 2027. Unlisted/review cuts (Parts 3–7) are intentionally excluded until the author publishes them.

Generated images live in the generator workspace under `out/reddit/` (gitignored) and can be rebuilt anytime with:

```bash
python3 film/reddit_kit.py
```

---

## 1. Visual Theme & Assets

| Reddit slot | File (`out/reddit/`) | Size | Notes |
| --- | --- | --- | --- |
| Subreddit icon | `icon.png` | 512×512 | Orange `ITEM` sticker on deep navy halftone circle |
| Desktop banner | `banner-desktop.png` | 1920×384 | Logo + `ITEM` sticker + all 4 heroes on the rooftop |
| Mobile banner | `banner-mobile.png` | 1600×480 | Centered wordmark + `ITEM` sticker, safe from icon crop |
| Post 1 (Pinned) | `post-01-start-here.jpg` | 1600×900 | Series premise card with all 4 heroes |
| Post 2 (Characters) | `post-02-squad-sheet.jpg` | 1600×1360 | Tiebi, Windman, Primm, Pho-boman + GD-RTV-02 card |
| Post 3 (Episode 1) | `post-03-part-1.jpg` | 1920×1080 | Official Part One cover (`Covers/01-EN.jpg`) |
| Post 4 (Episode 2) | `post-04-part-2.jpg` | 1920×1080 | Official Part Two cover (`Covers/02-EN.jpg`) |
| Post 5 (BTS) | `post-05-bts-concept-to-screen.jpg` | 1920×1080 | Tiebi turnaround sheet vs. Blender + Python render |
| Post 6 (Visual hook) | `post-06-wind-vision.jpg` | 1600×900 | Windman's cyan-on-black wind vision with Primm |
| Post 7 (World gag) | `post-07-gastrodefense.jpg` | 1600×720 | GastroDefense painted over School Canteen + conveyor robots |

**Color palette** (Mod Tools → Community appearance):

| Token | Hex | Where to use |
| --- | --- | --- |
| Base / Dark background | `#10152d` | Banner backdrop, header bar, post background accents |
| Key / Primary accent | `#ff802b` | Buttons, key highlights, `ITEM` flair, links |
| Secondary highlight | `#52d7e5` | Wind-vision accent, secondary flairs, subtle borders |
| Light text on dark | `#fff4d8` | Warm paper cream headlines |
| Comic shadow | `#b73425` | Occasional warning / spoiler accents |

---

## 2. Subreddit Passport (copy-paste into Mod Tools)

- **Suggested name:** `r/CrimeKickers` (fallback if taken: `r/CrimeKickersSeries`)
- **Community type:** Public
- **Short description (tagline):**
  > Official home of Crime Kickers — an original animated superhero comedy where a school cafeteria builds police robots, and one orange sticker turns a dad into lost property.
- **About / Sidebar description:**
  > **Crime Kickers** is an original animated superhero comedy set in Budapest.
  >
  > After a soup-related laboratory accident inside a former school canteen (*"Hot meals, cold justice"*), a polite security guard gets labeled `ITEM T-04`. To get home to his daughter, he ends up teaming up with a blind wind-user, a wall-phasing sword guy, and a hero born from spilled pho.
  >
  > Start from Part One and watch in order — English audio and captions included.

**Sidebar links (Community bookmarks / Links widget):**
- Watch in Order (Playlist) → `https://www.youtube.com/playlist?list=PLSsQ97T6rGI4`
- Part One — A Robot Thinks He's a Package → `https://youtu.be/Bwq8cD5vGCU`
- Part Two — Can a Whistle Stop a Robot Army? → `https://youtu.be/YG8TkYK6H24`
- YouTube Channel (`@crimekickers`) → `https://www.youtube.com/@crimekickers`

**Suggested post flairs:**
- `Episode` (`#ff802b`) — Official film releases & discussion threads
- `Characters` (`#52d7e5`) — Hero spotlights, powers, and lore questions
- `Behind the Scenes` (`#b89bff`) — Character sheets, Blender + Python pipeline, making-of
- `Fan Art & Memes` (`#ffb347`) — Community drawings, stickers, jokes
- `Discussion` (`#262b4e`) — Theories, favorite moments, questions

**Suggested rules:**
1. **Tag spoilers.** Use Reddit's spoiler tag for Part One & Two endings so new viewers can watch fresh.
2. **Be kind — no ITEM stickers on people.** Critique the show, not each other. Keep threads welcoming for families and animation fans alike.
3. **Only public links.** Don't post leaked or unlisted draft videos.
4. **Stay on topic.** Crime Kickers, indie animation, comics-to-film craft, and soup-based hero discussions.
5. **No spam or self-promo dumps.** If sharing your own art or animation process, tell us what you're working on and join the conversation.

---

## 3. Pinned Welcome Post (Post 1 — Pin after publishing)

- **Flair:** `Episode`
- **Image:** `out/reddit/post-01-start-here.jpg`
- **Title:**
  > Welcome to r/CrimeKickers! A robot thinks he's a package. His daughter needs him home. (Start Here)
- **Body:**

```markdown
**Crime Kickers** is an original animated superhero comedy set in Budapest — dry detective narration on top, absurd cafeteria-robot bureaucracy underneath, and a story about friendship and family at the center.

If you're new here, start with **Part One** and watch in order:

- **Watch the full playlist:** https://www.youtube.com/playlist?list=PLSsQ97T6rGI4
- **Part One (11:09):** *A Robot Thinks He's a Package. His Daughter Needs Him Home.* — https://youtu.be/Bwq8cD5vGCU
- **Part Two (6:59):** *Can a Whistle Stop a Robot Army?* — https://youtu.be/YG8TkYK6H24
- **YouTube channel:** https://www.youtube.com/@crimekickers

*(Both films have English audio and captions.)*

### What's the premise? (No spoilers)
A company called **GastroDefense** builds police robots inside a former school canteen. After a soup accident during lab inspection, a polite security guard named Tiebi gets stamped with an orange `ITEM` sticker — and the robots follow only one rule: **Sticker. Item. Box.**

More episodes are in production right now. We'll post release threads, character sheets, and behind-the-scenes looks at how we build the series in Blender + Python right here.

Drop a comment once you've watched — which power (or weakness) is your favorite so far?
```

---

## 4. Seed Posts (publish over 1–3 days before turning on ads)

### Post 2 — Character Intro
- **Flair:** `Characters`
- **Image:** `out/reddit/post-02-squad-sheet.jpg`
- **Title:**
  > Meet the squad: a dad who shrinks when he's scared, a blind wind-user, a wall-phaser, and a hero made of soup
- **Body:**

```markdown
Every superpower in *Crime Kickers* comes with a catch — and usually another member of the team is the only one who can cover it:

- **Tiebi** — Former security guard and dad. Changes size based on his feelings: fear shrinks him, joy and anger make him huge, calm keeps him normal. Adjusts his beret when everything's okay.
- **Windman** — Blind, loud, and brutally honest. The wind draws the world for him in blue lines — and he can hear a lie in a trembling breath. Weakness: steam blinds him completely.
- **Primm** — Quiet, fast, two swords, walks right through walls in a blue glow. Weakness: steel nearby turns him completely solid.
- **Pho-boman** — Born when soup spilled into a diving helmet. Always steaming hot. Weakness: the cold freezes his noodles solid. Main ambition: dinner.
- **GD-RTV-02** — A polite school-cafeteria police robot. Never angry, never rushing. Just three words: *Sticker. Item. Box.*

If you had to survive one workday with one of these weaknesses, which one could you live with?
```

### Post 3 — Part One Discussion Thread
- **Flair:** `Episode`
- **Image:** `out/reddit/post-03-part-1.jpg`
- **Title:**
  > [Episode 1 Discussion] A Robot Thinks He's a Package. His Daughter Needs Him Home. (11 min)
- **Body:**

```markdown
**Watch Part One:** https://youtu.be/Bwq8cD5vGCU
**Series playlist:** https://www.youtube.com/playlist?list=PLSsQ97T6rGI4

Marcel promised his daughter he'd be there for Family Day. Then the front door at work stopped recognizing him as a person — and his new name became **ITEM T-04**.

The company offers him a way home. All he has to do is turn in three strangers. By dinner, they're his friends.

*(Please tag major ending spoilers with `>!spoiler!<` for new viewers!)*

**Questions to kick off the thread:**
- What was the moment that hooked you?
- Favorite gag from GastroDefense?
- Did you notice the orange sticker rule before the big payoff?
```

### Post 4 — Part Two Discussion Thread
- **Flair:** `Episode`
- **Image:** `out/reddit/post-04-part-2.jpg`
- **Title:**
  > [Episode 2 Discussion] Can a Whistle Stop a Robot Army? (7 min)
- **Body:**

```markdown
**Watch Part Two:** https://youtu.be/YG8TkYK6H24
**Haven't seen Part One yet?** Start here: https://youtu.be/Bwq8cD5vGCU

Thousands of robots are marching into the sea — and they'll be here by breakfast. A whistle used to put them to sleep, but nobody on the team knows how the tune ends. Windman goes looking for the one man who does.

*(Tag spoilers with `>!spoiler!<`!)*

**Questions:**
- How did the wind-vision warehouse scenes feel?
- What do you think that extra note at the very end means?
```

### Post 5 — Behind the Scenes (great for organic Reddit too!)
- **Flair:** `Behind the Scenes`
- **Image:** `out/reddit/post-05-bts-concept-to-screen.jpg`
- **Title:**
  > From character turnaround sheet to finished cel-shaded 3D film — how we make Crime Kickers with Python + Blender
- **Body:**

```markdown
We wanted *Crime Kickers* to read like a crisp comic book in motion, without losing the speed of a tiny indie crew.

Here's Tiebi on the left (our original turnaround sheet) next to a finished frame from Part One rendered in Blender using Python-driven rigs, toon shaders, and ink outlines.

Every character starts with one clear silhouette and one visual rule — Tiebi's beret, Windman's blue-and-red blindfold, Primm's glowing visor, Pho-boman's brass diving helmet filled with soup.

Happy to answer any questions about the animation pipeline, toon shading, or scripting shots in Blender!

**Watch Part One:** https://youtu.be/Bwq8cD5vGCU
```

### Post 6 — Visual Hook (short scroll-stopper)
- **Flair:** `Characters`
- **Image:** `out/reddit/post-06-wind-vision.jpg`
- **Title:**
  > How do you show a blind superhero "seeing" a dark warehouse with wind? Blue lines on black.
- **Body:**

```markdown
In *Crime Kickers*, Windman doesn't see light — the wind draws every shelf, doorway, and moving breath for him in cyan outlines. Which also means when the lights go out in Part Two, he's suddenly the strongest hero in the room (until someone boils soup and fills the place with steam).

From **Part Two:** https://youtu.be/YG8TkYK6H24
*(New here? Start with Part One: https://youtu.be/Bwq8cD5vGCU)*
```

### Post 7 — World-Building Gag
- **Flair:** `Discussion`
- **Image:** `out/reddit/post-07-gastrodefense.jpg`
- **Title:**
  > The villain company's HQ is literally a former school canteen with a new sign bolted over the old one
- **Body:**

```markdown
Corporate motto: **"Hot meals, cold justice."**

Honestly, a robot army built in a converted cafeteria explains why an accident with soup kicks off the entire series.

Watch how it goes wrong in **Part One:** https://youtu.be/Bwq8cD5vGCU
```

---

## 5. Before Running Reddit Ads (Checklist)

- [x] Subreddit created (`r/CrimeKickers`, public, `over18=false`), rules (5), flairs (5), sidebar links, icon (`256×256`), header, and banner (`1280×384`) uploaded via API.
- [x] All 7 starter posts published with images, stickied mod comments, and Post 1 pinned at top.
- [x] Clean SFW brand profile `u/CrimeKickersShow` created and added as moderator.
- [ ] Double-check `r/CrimeKickers` works cleanly on mobile **signed out** (links open YouTube Part One & playlist).
- [ ] Optional: upload `out/reddit/banner-desktop.png` (1920×384) and set custom colors in Mod Tools for the newer desktop design (`structured_styles` requires an additional OAuth scope).
- [x] Ads campaign & 4 ads created in `PAUSED` mode under `u/CrimeKickersShow` — see [[Reddit — Ads Campaign]].

---

## 6. Live Status (2 January 2027)

- **Subreddit:** https://www.reddit.com/r/CrimeKickers/
- **Brand profile / moderator:** `u/CrimeKickersShow` (`t2_2uacwglnqg`, SFW)
- **Flair IDs:**
  - `Episode`: `64f94356-0645-11f2-8d70-d271c37c7be6`
  - `Characters`: `6523afb0-0645-11f2-a1ec-faa004e77e6f`
  - `Behind the Scenes`: `655c965e-0645-11f2-b283-02924f5bb25f`
  - `Fan Art & Memes`: `6592dc82-0645-11f2-9c11-9288d9309a84`
  - `Discussion`: `65c213f8-0645-11f2-8f67-76953092e643`

| # | Post | URL |
| --- | --- | --- |
| 1 (Pinned) | Welcome / Start Here | https://reddit.com/r/CrimeKickers/comments/1yz9p0x/welcome_to_rcrimekickers_a_robot_thinks_hes_a/ |
| 2 | Meet the squad | https://reddit.com/r/CrimeKickers/comments/1yz9ovp/meet_the_squad_a_dad_who_shrinks_when_hes_scared/ |
| 3 | Episode 1 Discussion | https://reddit.com/r/CrimeKickers/comments/1yz9ori/episode_1_discussion_a_robot_thinks_hes_a_package/ |
| 4 | Episode 2 Discussion | https://reddit.com/r/CrimeKickers/comments/1yz9one/episode_2_discussion_can_a_whistle_stop_a_robot/ |
| 5 | BTS: Concept → Blender + Python | https://reddit.com/r/CrimeKickers/comments/1yz9oj7/from_character_turnaround_sheet_to_finished/ |
| 6 | Wind-vision hook | https://reddit.com/r/CrimeKickers/comments/1yz9odg/how_do_you_show_a_blind_superhero_seeing_a_dark/ |
| 7 | GastroDefense / school canteen | https://reddit.com/r/CrimeKickers/comments/1yz9o5h/the_villain_companys_hq_is_literally_a_former/ |
