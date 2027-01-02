# Crime Kickers — Reddit Ads Campaign & Operations

Operational reference for the Reddit launch campaign prepared on 2 January 2027.
All secrets, tokens, emails, and credentials live exclusively in local `kv` stash — never in git.

Related docs: [[Reddit — Subreddit Kit]] · [[YouTube — Audience development]]

---

## 1. Active Accounts & Structure (Safe Reference IDs)

- **Subreddit:** `https://www.reddit.com/r/CrimeKickers/` (public, SFW)
- **Clean SFW Brand Profile:** `u/CrimeKickersShow` (`t2_2uacwglnqg`)
- **Active Business (funded):** `Crime Kickers` (`62e37205-153e-4213-b9e1-c8aa0c08936d`)
- **Active Ad Account:** `Crime Kickers 1/2/2027` (`a2_kacc8mnfdqix`, `EUR`, `SELF_SERVE`, `VALID`)
- **Funding status (2 Jan 2027):** card approved (`is_servable: true`, credit limit `EUR 100`, funding ID `2451325`)
- **Ads Manager billing URL:** `https://ads.reddit.com/account/a2_kacc8mnfdqix/billing`

> **Cleanup note:** A second auto-created unfunded ad account (`a2_kacec29suhgi`, business `6f983a16-792d-417d-a39d-4313a6bbbc83`) owns `u/CrimeKickersShow` natively and shared it via Partner Sharing into `a2_kacc8mnfdqix`. Its duplicate draft campaign, ad groups, and ads were **archived** on 2 Jan 2027 (Reddit requires archiving for 3 hours before hard deletion).

---

## 2. Campaign Draft (Strictly `PAUSED` Until Author Launches)

- **Campaign:** `Crime Kickers Launch Test — Parents vs Indie Anim (PAUSED)`
  - ID: `2670249495932776132`
  - Objective: `CLICKS` (`BIDLESS` / `CPC`)
  - Status: `PAUSED` (`EUR 0` spent)
  - Note: Reddit Ads API v3 requires `spend_cap >= EUR 100` (`100_000_000` micro-EUR), so spend is controlled via daily budget (`EUR 5/day` per group) and manual stop.

### Group A — Parents & Family Comedy (18+)
- **Ad Group ID:** `2670249507675807396` (`PAUSED`, `EUR 5/day`)
- **Geos:** `US`, `GB`, `CA`, `AU`
- **Communities:** `r/Parenting`, `r/daddit`, `r/Mommit`, `r/cartoons`
- **Interests:** `parenthood_v3`, `family_v3`, `animation_v3`, `comedy_v3`
- **Ads:**
  - `2670263333308117954` — **Parents — Start Here (Subreddit)**
    - Structured post: `t3_1yza8dq` (image `post-01-start-here.jpg`)
    - Destination: `https://www.reddit.com/r/CrimeKickers/comments/1yz9p0x/welcome_to_rcrimekickers_a_robot_thinks_hes_a/`
  - `2670263337890820833` — **Parents — Part One (YouTube UTM)**
    - Structured post: `t3_1yza8so` (image `post-03-part-1.jpg`)
    - Destination: `https://youtu.be/Bwq8cD5vGCU?utm_source=reddit&utm_medium=paid&utm_campaign=ck_launch&utm_content=parents_yt`

### Group B — Indie Animation, Comics & Blender (18+)
- **Ad Group ID:** `2670249516531781440` (`PAUSED`, `EUR 5/day`)
- **Geos:** `US`, `GB`, `CA`, `AU`
- **Communities:** `r/animation`, `r/IndieAnimation`, `r/comics`, `r/blender`, `r/cartoons`
- **Interests:** `animation_v3`, `comics_v3`, `superhero_v3`, `filmmaking_v3`, `digital_art_v3`
- **Ads:**
  - `2670263343378647962` — **Indie Anim — BTS Concept to 3D**
    - Structured post: `t3_1yza8ua` (image `post-05-bts-concept-to-screen.jpg`)
    - Destination: `https://youtu.be/Bwq8cD5vGCU?utm_source=reddit&utm_medium=paid&utm_campaign=ck_launch&utm_content=indie_bts`
  - `2670263348813161689` — **Indie Anim — Wind Vision Hook**
    - Structured post: `t3_1yza8vr` (image `post-06-wind-vision.jpg`)
    - Destination: `https://youtu.be/Bwq8cD5vGCU?utm_source=reddit&utm_medium=paid&utm_campaign=ck_launch&utm_content=indie_wind`

---

## 3. Why Target Parents & Indie Animation (Not Kids)

- Reddit is 13+ and Reddit Ads targets **adults (18+)** only — young kids (6–12) are not on Reddit, and project rules prohibit targeting children.
- **Parents** of kids 6–12 *are* on Reddit and respond to smart, warm, non-violent shows they can enjoy *with* their kids (7–11 min episodes, English captions). Because `Made for Kids` videos on YouTube disable comments/notifications, `r/CrimeKickers` also serves as the discussion hub.
- **Indie animation / comics / Blender** fans watch pilots directly, engage with process posts, and share with friends and families.
- **Measurement:** after 3–5 days live, compare both groups on CTR, CPC, `r/CrimeKickers` subscribers, and YouTube Studio external referrer traffic (`reddit.com` / UTM `ck_launch`).

---

## 4. Local Scripts & Stash Keys (Names Only)

Scripts live in the sibling generator repo (`../crimekickersgen/film/`):

| Script | Purpose |
| --- | --- |
| `reddit_kit.py` | Regenerate subreddit icon, banners, and post visuals into `out/reddit/` (gitignored) |
| `reddit_auth.py` | OAuth helper for Reddit Ads API (`ads` profile) and status check (`check`) |
| `reddit_script_token.py` | OAuth helper for Data API via personal `script` app (no password/2FA needed) |
| `reddit_setup.py` | Create/configure `r/CrimeKickers`, rules, flairs, legacy icon/banner, and 7 posts |
| `reddit_ads_setup.py` | Build/inspect the `PAUSED` A/B test campaign (`create` / `status`) |

Required `kv` key **names** (values stay only in `kv`; temporary password key was deleted after OAuth setup):
- Data API (`script` app): `secrets/crimekickers/reddit-script-client-id`, `secrets/crimekickers/reddit-script-client-secret`, `secrets/crimekickers/reddit-script-redirect-uri`, `secrets/crimekickers/reddit-refresh-token`, `secrets/crimekickers/reddit-username`
- Ads API (`web app`): `secrets/crimekickers/reddit-client-id`, `secrets/crimekickers/reddit-client-secret`, `secrets/crimekickers/reddit-redirect-uri`, `secrets/crimekickers/reddit-ads-refresh-token`

---

## 5. API Gotchas Learned

1. **Separate apps/scopes:** The `web app` only had access to Ads API scopes (`adsread adsedit`, no colons); Data API scopes (`modconfig`, `submit`, etc.) worked via the `script` app.
2. **No password grant with 2FA:** Use standard OAuth `authorization_code` (`duration=permanent`) instead of `grant_type=password` — avoids `invalid_grant` and avoids storing passwords.
3. **NSFW / profile mismatch:** Reddit Ads blocks creating ads from NSFW profiles and requires the post owner to match a profile assigned to both the **business** *and* the **ad account**.
4. **Structured post job schema (v3):** `POST /api/v3/profiles/{profile_id}/structured_posts/jobs` expects `creative.image.media = {"type": "URL", "url": "<public image>"}` and polls `GET /api/v3/structured_posts/jobs/{job_id}`.
5. **Deleting campaigns:** Reddit requires `PATCH /api/v3/{ads|ad_groups|campaigns}/{id}` with `{"configured_status": "ARCHIVED"}` first; hard `DELETED` is only allowed 3 hours after archiving.
6. **Public links only:** Never put unlisted/draft YouTube links (Parts 3–7) in subreddit posts or ads until the author publishes them.
