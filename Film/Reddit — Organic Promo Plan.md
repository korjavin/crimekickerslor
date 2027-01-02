# Crime Kickers — Organic Reddit Promo Plan

Checked live subreddit rules via Reddit Data API on 2 January 2027.
Do **not** post externally without the author's explicit yes for each subreddit.

Related docs: [[Reddit — Subreddit Kit]] · [[Reddit — Ads Campaign]]

---

## 1. Subreddit Rule Audit (2 January 2027)

### Avoid (strict Gen-AI bans or no self-promo)

| Subreddit | Subscribers | Why we skip |
| --- | ---: | --- |
| `r/animation` | 2.0M | Rule 1: **No Gen AI — instant permaban** |
| `r/IndieAnimation` | 32K | Rule 4: **No AI-generated content** (removal + strike) |
| `r/cartoons` | 433K | Rules 4 & 9: **No AI-generated content** + no self-promo / YouTube links |
| `r/comics` | 3.9M | Rule 8: **No AI comics** (even partially assisted) |

### Safe & Relevant (with honest disclosure)

| Subreddit | Subscribers | Key requirements | Best angle |
| --- | ---: | --- | --- |
| `r/blender` | 1.48M | Rules 2 & 4: Blender must play a major role; **disclose what Blender was and wasn't used for**; no deception; no paid product ads | Real Python + Blender cel-shaded rendering pipeline breakdown (with honest note on AI-assisted steps) |
| `r/aivideo` | 441K | Rule 1: **Native video upload** (1080p, 8s–15m, ≤1GB, PG-13), new accounts allowed; original music & IP only | Short self-contained clip (e.g. 15–60s) or full episode uploaded natively |
| `r/AIAnimation` | 2.3K | Built specifically for AI-assisted animation creators | Friendly showcase + workflow summary |
| `r/ArtificialInteligence` | 2.0M | Rule 3 (*Builders Welcome with Substance*): standalone technical value even without outbound link; flair `Project / Build` | Honest build log: scripting consistent cel-shaded 3D episodes with Python + Blender + AI tools |

---

## 2. Draft Posts (Ready to Publish After Author Approval)

> **Honesty rule:** Always state clearly what Blender + Python rendered and where AI tools were used (e.g., character/concept exploration, coding assistance, voice generation). Never imply an AI-assisted asset was hand-drawn or hand-acted.

### Draft A — `r/blender` (Image post + technical comment)
- **Account:** `u/CrimeKickersShow` (check age/karma limits if filtered; otherwise discuss with author)
- **Image:** `out/reddit/post-05-bts-concept-to-screen.jpg` (or better: `out/reddit/post-06-wind-vision.jpg` — pure Blender viewport/render aesthetic!)
- **Title:**
  > I script full cel-shaded episodes in Python + Blender (transparent breakdown of what Blender renders vs. where AI helps)
- **Top-level comment (disclosing everything honestly):**

```markdown
Sharing a look at our workflow for **Crime Kickers**, an original animated superhero comedy.

**What Blender + Python does (100% of the final image):**
- All scenes, cameras, character rigs, props, lighting, toon shaders, and ink outlines are built and driven by Python scripts in Blender.
- Every shot of the finished episode (including stylized sequences like Windman's cyan-on-black "wind vision" warehouse) is rendered out of Blender — not generated as video.
- Shots, cuts, audio mixing, and subtitles are assembled automatically with Python + FFmpeg.

**Where AI tools are used (so nothing is misrepresented):**
- Early character/concept exploration and turnaround references before building the 3D rigs.
- Voice synthesis (ElevenLabs) and localized dub tracks.
- Coding/scripting assistance when iterating on scene scripts.

Happy to share details on how we handle toon shading, ink lines, or driving Blender shots from Python!

*(If you want to see how the finished 11-minute Part One looks in motion, it's free on YouTube: https://youtu.be/Bwq8cD5vGCU — no paid product or course.)*
```

### Draft B — `r/ArtificialInteligence` (Text post, flair: `Project / Build`)
- **Title:**
  > Build log: producing consistent 7–11 min cel-shaded animated episodes with Python + Blender + AI tools
- **Body:**

```markdown
A lot of AI-video experiments struggle with two things: **character consistency** across hundreds of shots and **actual editing/blocking control**.

We took a hybrid route for an original animated superhero comedy (*Crime Kickers*, free on YouTube):

1. **Let AI do what it's good at early** — ideation checks, early turnaround references, coding help for shot scripts, and voice synthesis (plus multi-language dubbing and subtitles).
2. **Let Blender + Python do the actual filming** — deterministic 3D rigs, sets, cameras, toon shading, ink outlines, and reusable animation helpers. Characters stay on-model from shot 1 to shot 150, and fixing one camera angle or arm pose only requires re-rendering that single shot.
3. **Automate assembly & QA** — Python + FFmpeg handle frame assembly, subtitles, contact sheets, and checks for arm/prop clipping before each cut.

Biggest lesson so far: **scripted 3D gives you determinism, while AI removes the solo-creator bottleneck** on voices, localization, and rapid iteration. The hardest part is still pure storytelling — making sure a dry, visual joke actually reads clearly on the first watch.

Happy to answer questions about the hybrid pipeline, shot scripting, or localization setup.
```

### Draft C — `r/aivideo` (Native Video Upload)
- **Important:** Must upload a **native 1080p MP4** (8s–15min, ≤1GB, original music/audio only — e.g. one of the short clips in `out/shorts/` converted to 1080p horizontal or vertical, or a short promo excerpt from Part One/Two).
- **Title:**
  > Crime Kickers — hybrid animated superhero comedy (scripted Blender 3D + AI-assisted voices & pre-vis)
- **Body / caption:**
  > A former school canteen builds police robots, and one orange `ITEM` sticker turns a dad into lost property. Original IP, original score/audio, rendered in Blender via Python scripts with AI-assisted pre-vis and voices. Full 11-min Part One is free on YouTube (link in `r/CrimeKickers`).

### Draft D — `r/AIAnimation` (Image or native clip post)
- **Image:** `out/reddit/post-06-wind-vision.jpg` (or native video clip)
- **Title:**
  > Hybrid workflow: why we render our episodes in scripted Blender 3D instead of pure video generation (Crime Kickers)
- **Body:** Short summary linking to Draft B's hybrid lesson + free Part One on YouTube (`https://youtu.be/Bwq8cD5vGCU`) and `r/CrimeKickers`.

---

## 3. Posting Rules for Ourselves

- **One subreddit at a time**, spaced out (at least 24–48 hours apart) so it never looks like spam.
- Always **answer every comment** honestly and respectfully.
- Check whether `u/CrimeKickersShow` meets account-age / karma requirements before posting; if filtered, report back rather than bypassing limits.
- Never put unlisted/draft episode links (Parts 3–7) anywhere publicly.
