---
name: reddit-post
description: Draft, rule-check, and (after explicit approval) publish Crime Kickers organic posts to Reddit subreddits as u/CrimeKickersShow. TRIGGER when: the user asks to write, prepare, or publish a Reddit post ('пост в r/blender', 'запость на Reddit', 'пост на реддит', 'подготовь пост в сабреддит', 'reddit post', 'post to r/...') for Crime Kickers.
---

# Crime Kickers — Reddit Post Skill

Turn a short request (e.g. *"пост в r/blender про cel-shading"* or *"пост в r/aivideo с роликом"*) into a rule-safe, honest, ready-to-approve Reddit post published **only** as `u/CrimeKickersShow`.

## 1. Read Context First

Before drafting, read:
1. `Film/Reddit — Organic Promo Plan.md` (rule audit, existing drafts, and past published links)
2. `Film/Reddit — Subreddit Kit.md` (verified public YouTube links and visual assets)
3. `Film/Series/Сериал — Начать здесь.md` (short series premise, canon, tone)
4. For technical/BTS posts: inspect 2–3 real scripts in `../crimekickersgen/film/` (`film.py`, `kit.py`, `fx.py`, `heroes/`, `scenes/`) so every technical claim is accurate.

## 2. Account Safety (Mandatory)

- **Post ONLY as `u/CrimeKickersShow`** (`t2_2uacwglnqg`), **never** as the author's personal Reddit account.
- Before submitting anything, verify `GET https://oauth.reddit.com/api/v1/me` returns `"name": "CrimeKickersShow"`.
- `secrets/crimekickers/reddit-refresh-token` in `kv` is tied to the author's **personal** account — **do not use it** for publishing posts.
- Use a separate token key `secrets/crimekickers/reddit-show-refresh-token` (if missing, get it via OAuth `authorization_code` with `duration=permanent` while authorized as `u/CrimeKickersShow`, without overwriting the personal token — or hand off for manual posting if preferred).
- `u/CrimeKickersShow` is a young brand account (created 2 Jan 2027). If a subreddit filters posts by account age or karma, **never** bypass filters — stop and tell the user.

## 3. Check Live Subreddit Rules Before Drafting

Always fetch the target subreddit's **live** info via Reddit Data API (`GET /r/<sub>/about.json`, `GET /r/<sub>/about/rules.json`, and available link flairs) before writing:

- **Known no-go subs (re-verify if asked):**
  - `r/animation` — Rule 1: No Gen AI (**instant permaban**).
  - `r/IndieAnimation` — Rule 4: No AI-generated content (removal + strike).
  - `r/cartoons` — Rules 4 & 9: No AI-generated content + no self-promo/YouTube links.
  - `r/comics` — Rule 8: No AI comics (even partially assisted).
- **Check every rule:** AI/gen-AI rules, self-promo limits, native video vs link requirements, wireframe/viewport proof rules, required flair, spoiler tags, and age/karma restrictions.
- If the target subreddit bans AI-assisted or self-promo posts, **stop and warn the user** before drafting a promo post.

## 4. Non-Negotiable Content Rules

1. **Strict honesty & AI disclosure:** Clearly state **what Blender + Python rendered** (100% of the final 3D cel-shaded image, rigs, sets, cameras, toon shaders, ink lines, FFmpeg assembly) vs. **where AI assisted** (early concept/turnaround references, ElevenLabs voices/dubbing, coding/scripting assistance). Never pass an AI-assisted turnaround reference as a hand-drawn sheet or a 3D render.
2. **Public links only:** Never mention or link unlisted/draft episodes. Verify which episodes are public (from `Film/Reddit — Subreddit Kit.md` or YouTube oEmbed) before linking. Put YouTube links gently at the end of a comment or body — never as clickbait.
3. **No paid-product promotion:** Crime Kickers episodes are free on YouTube; no ads for courses/paid services.
4. **No private info or secrets:** Never include personal names, surnames, emails, personal Reddit handles, home paths, private domains, passwords, tokens, or OAuth codes in posts, docs, or commits.
5. **Tone:** English, calm, builder-to-builder / artist-to-artist. No hype, no "watch my show!!", no spammy emoji walls. End with a genuine technical or story question to invite discussion.
6. **Pacing:** Space external subreddit posts at least 24–48 hours apart.

## 5. Visual Assets

Existing ready assets in `../crimekickersgen/out/reddit/` (gitignored):
- `post-01-start-here.jpg` — premise card with all 4 heroes
- `post-02-squad-sheet.jpg` — character lineup + GD-RTV-02
- `post-03-part-1.jpg` / `post-04-part-2.jpg` — official covers for public Parts 1 & 2
- `post-05-bts-concept-to-screen.jpg` — turnaround reference vs Blender frame *(must disclose the left panel is an early reference, not a 3D render)*
- `post-06-wind-vision.jpg` — cyan-on-black Blender "wind vision" render
- `post-07-gastrodefense.jpg` — GastroDefense over School Canteen + conveyor robots

For `r/blender`, prefer adding a **wireframe / solid viewport / clay proof shot** from Blender (ask the user before running Blender; follow `AGENTS.md`). For `r/aivideo`, prepare a **native 1080p MP4 upload** (8s–15m, ≤1GB, original music/IP only).

## 6. Approval Gate (Always via `agtermctl review`)

Before publishing, **always** open the draft for user review with **`agtermctl review`** (when running inside agterm):

1. Build a self-contained preview file (prefer static HTML with `--render` when an image is attached, so the user sees the image, title, flair, body, top-level comment, target subreddit, rule check summary, and confirmed account `u/CrimeKickersShow` together; or Markdown if text-only). Keep temporary preview files out of git (e.g. in scratch or `../crimekickersgen/out/reddit/`).
2. Open it in agterm (include `--cards` if asking the user to pick between 2–3 title options):
   ```bash
   agtermctl review open preview.html --render --title "Reddit post: r/<sub>" \
     --target "$AGTERM_SESSION_ID" --socket "$AGTERM_SOCKET" --wait
   ```
   *(For markdown drafts, omit `--render`; run `--wait` in the background if tool calls have a timeout. Exit `0` = submitted, `2` = canceled, `1` = error.)*
3. If `agtermctl` / `$AGTERM_SESSION_ID` is unavailable, fall back to presenting the full draft directly in chat.
4. **Never publish on cancel, error, or unaddressed notes.** If the user leaves inline edits/notes/questions in the review, apply them and re-open `agtermctl review` for final confirmation. Publish **only** after the user explicitly approves the final version.

Include in every review:
- Target subreddit's key rules summary (and any age/karma filter risk)
- 2–3 title options (or final chosen title)
- Image/gallery/video asset preview (and whether extra viewport renders are worth making)
- Full post body + top-level comment (with honest AI disclosure) + proposed flair
- Confirmed posting account (`u/CrimeKickersShow`)

## 7. Publishing & Logging

- Helper script: `../crimekickersgen/film/reddit_setup.py` (`Reddit` class supports `upload_media_asset()`, `POST /api/submit`, `POST /api/comment`, and `GET /api/v1/me`).
- Required `kv` key **names** (never print values):
  - `secrets/crimekickers/reddit-script-client-id`
  - `secrets/crimekickers/reddit-script-client-secret`
  - `secrets/crimekickers/reddit-script-redirect-uri`
  - `secrets/crimekickers/reddit-show-refresh-token` *(for `u/CrimeKickersShow`)*
- After publishing:
  1. Log the live post URL, date, subreddit, and flair in `Film/Reddit — Organic Promo Plan.md` (or `Film/Reddit — Subreddit Kit.md` for `r/CrimeKickers`).
  2. Commit and push only your changed files to branch `film`.
  3. Report the live link concisely in Russian.
