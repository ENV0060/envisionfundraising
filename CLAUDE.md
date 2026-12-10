# Envision Fundraising Inc. — Website Project

## Overview
Multi-page marketing website for **Envision Fundraising Inc.**, a Canadian/US company running face-to-face donor fundraising campaigns for major charities. Built as clean multi-page HTML/CSS/JS — no frameworks.

## Start Here (for a new session)

### Where the code lives
- **Live site**: https://envisionfundraising.ca (Netlify; auto-deploys from GitHub `ENV0060/envisionfundraising`, branch `main`). Also served at `envisionfundraising.netlify.app`.
- **Work in a git worktree, not the main folder.** All edits since March were made on branch `claude/site-updates` in `/Users/ollie/Envision - Website/.claude/worktrees/eloquent-hugle`, pushed to `main`. The main folder (`/Users/ollie/Envision - Website`) is Ollie's **photo/document drop folder** and its own `main` checkout is stale with local changes — do not edit or commit there.
- **First thing each session**: `git fetch origin` and make sure your branch contains `origin/main` (`git log --oneline -1 origin/main`); if starting a new worktree, base it on `origin/main`.

### Workflow Ollie expects
1. Make the change → **verify in the preview** (`preview_start` name `envision-site`; desktop ~1280px, and mobile) → commit locally with a clear message.
2. **Do not push until Ollie says "push"** (Ollie often batches several changes first). To push, Ollie pastes a GitHub token in chat; push with it inline and never store it:
   `git -c credential.helper= push "https://x-access-token:<TOKEN>@github.com/ENV0060/envisionfundraising.git" <branch>:main`
   Then confirm the change is live on envisionfundraising.ca (curl the page / script with a cache-busting query) and remind Ollie to delete the token.
3. **Cache busters**: every page links `style.css?v=N` and `script.js?v=N` (currently **v=132**). Bump N on all 7 pages whenever CSS or JS changes. Images replaced under the same filename also need a `?v=` (e.g. `John MacInnis.png?v=2`).
4. Keep `CLAUDE.md` and `CHANGES-NEEDED.md` (open to-dos) up to date as part of each change.
5. **Shareable preview** (Netlify branch deploys are ON): push to branch `redesign-preview` instead of `main` (`... push "https://x-access-token:<TOKEN>@github.com/ENV0060/envisionfundraising.git" claude/site-updates:refs/heads/redesign-preview`) and it builds at https://redesign-preview--envisionfundraising.netlify.app within ~30s (first few seconds can 404 while it propagates). The live site is untouched. Ollie uses this to gather feedback on the client-facing redesign.

### Photos
- Ollie drops originals in the main folder (e.g. `/Users/ollie/Envision - Website/Photos/...`). Copy **web-sized** versions into the worktree: `sips -Z 1600 -s format jpeg -s formatOptions 80 <src> --out <dst>` (team headshots ~800px). Never commit the 5–17 MB camera originals.
- Check what arrives: phone screenshots may have black bars to crop out; files named `.jpg` may really be PNG/WebP; phone exports with `uuid=…&code=…` names get renamed (e.g. `flare-<8 chars>.jpg`).
- After adding collage photos, review crops at tile shape and add `photoFocus` entries as needed (see Join page section).
- **Photo Crop Review page** (Claude artifact, private to Ollie): https://claude.ai/artifact/AD9PtxaKdGyq1fWGq3eCKe — shows every photo as the site crops it; Ollie ticks "Redo" and pastes back a list of IDs (C12, T3, BD-Windsor…). Regenerate it after photo changes with `ruby -E UTF-8:UTF-8 tools/crop-review/build.rb` (writes `photo-crop-review.html` there), then republish that file to the same artifact URL.

### Copy (writing) preferences
- Keep Ollie's voice; tighten rather than rewrite. Explain small grammar fixes in a line.
- Avoid run-on sentences and comma chains, slogan-style "punchy" lines, and generic/eye-roll phrasing ("a force in…", "change the world"). Prefer concrete facts (e.g. "500,000 donors… sights set on a million").
- Don't invent claims or numbers; use only figures already on the site or given by Ollie.
- Offer 2–3 options when Ollie is workshopping, with a recommendation.

## Design System

### Colours
| Token          | Hex       | Usage                    |
|----------------|-----------|--------------------------|
| `--navy`       | `#0B1F3A` | Primary background       |
| `--charcoal`   | `#1C1C2E` | Alternate dark sections  |
| `--off-white`  | `#F5F0EB` | Body text, light sections|
| `--gold`       | `#D4A84B` | CTAs, accents, highlights|
| `--gold-hover` | `#E0BC6A` | Hover state for gold     |
| `--white`      | `#FFFFFF` | Headings, cards          |
| `--grey-text`  | `#A0A0B0` | Secondary/muted text     |
| `--dark-card`  | `#141426` | Card backgrounds         |

### Typography
- **Page and section titles (all h1/h2):** DM Serif Display (since 2026-12-05; one weight, so forced to 400; gold highlight phrases are italic). Set in one block at the end of style.css (`--font-display`). Also used for the Join city titles (`#detail-team-heading`, the Directorship spotlight h3) and the editorial CTA block titles (`.team-cta-block h3`).
- **Smaller headings (h3/h4, card titles, eyebrows, buttons):** Outfit
- **Body:** Inter (400–600 weight)
- Both loaded via Google Fonts

### Design Feel
Warm and mission-driven but visually sophisticated. Not generic nonprofit — more like a premium consulting or tech company that happens to do fundraising.

## File Structure
```
Envision - Website/
├── index.html              # Homepage (complete)
├── style.css               # Shared stylesheet
├── script.js               # Shared JavaScript
├── about.html              # About Us (complete)
├── team.html               # Meet the Team (complete)
├── partner.html            # Partner With Us (complete)
├── charities.html          # Launch Your Campaign (complete — charity portal)
├── join.html               # Join a Team Near You (complete — interactive city explorer)
├── contact.html            # Apply Now page (complete — Netlify form)
├── Photos/                 # Team & brand photos
│   ├── John MacInnis.png
│   ├── Aidan Hughes.jpg
│   ├── Oliver Beatty.png
│   ├── Michael Beatty.png
│   ├── Megan White.jpg
│   ├── Krystal Shannon.jpg
│   ├── Envision Logo.jpg
│   └── Envision Logo - Inspire Change.png
├── Photos/Company Team Photos/  # Generic team photos for join page collage
│   ├── 2026 Gala/          # 13 web-sized gala photos (originals kept outside the site)
│   └── Join a Team Landing Photos/  # 5 static photos for join landing hero
├── index-new-logo.html     # Save state: [ENVISION] CSS text logo version
├── style-new-logo.css      # Save state: [ENVISION] CSS text logo version
├── join-cramped-save.html  # Save state: join page before un-cramping
├── style-cramped-save.css  # Save state: style before un-cramping join page
├── Location Photos/        # City skyline/landmark photos
│   ├── Ottawa, ON.jpg
│   ├── Toronto, ON.jpg
│   ├── Vancouver, BC.jpg
│   ├── Calgary, AB.jpg
│   ├── Edmonton, AB.webp
│   ├── Halifax, NS.jpg
│   ├── Columbus, OH.jpg    (unused — Columbus office removed)
│   └── Windsor, ON.jpg
├── Charity Logos/           # Logo image files
│   ├── Save the Children Logo.png
│   ├── Amensty International Logo.png   (note: filename typo preserved)
│   ├── Oxfam Logo.png
│   ├── CARE Logo.png
│   ├── Children Believe Logo.png
│   ├── Hope and Healing Logo.png
│   ├── SOS Children's Villages Logo.png
│   └── Trillium Health Partners Logo.jpg
├── Charity Websites List.docx
├── Considerations and To-Do's.docx
├── CLAUDE.md               # This file
└── .claude/
    └── launch.json         # Preview server config (Ruby HTTP)
```

## Dev Server
Ruby HTTP server on port 8080. Config in `.claude/launch.json`:
```json
{
  "name": "envision-site",
  "runtimeExecutable": "ruby",
  "runtimeArgs": ["-run", "-e", "httpd", ".", "-p", "8080"],
  "port": 8080
}
```
**Note:** Python3 http.server does NOT work — Xcode Command Line Tools not installed. Use Ruby.

To view on phone: same Wi-Fi network, navigate to `http://<laptop-ip>:8080`.

## Hidden files on the live site
`netlify.toml` (repo root) runs a build command that deletes CLAUDE.md, CHANGES-NEEDED.md, the .docx files, the save-state pages and `tools/` from every deploy, so they are not publicly downloadable. Add any new internal file to that command.

## Git
- Remote: GitHub (`origin`)
- **Push command**: `git -c credential.helper= push` — bypasses macOS Keychain credential helper which caches stale tokens. Uses inline token auth instead.

## Homepage (index.html)

8 sections including decorative curve dividers (stripped down from earlier 10-section version):

1. **Navigation** — Fixed sticky nav with Inspire Change logo image + hamburger (homepage has no visible nav-links). The hamburger opens the **menu panel v2** (2026-12-10, identical on every page): navy gradient with a gold left edge and two faint gold rings, four links in the display font (1.22rem, trimmed back to stay subtle; panel 340px on desktop, full width on phones) (Partner With Us, Join a Team Near You, About Us, Meet the Team, each with a small grey descriptor under it (`.dd-sub`; removed and restored 2026-12-10 because the menu was harder to scan without them)), links glide in when it opens, the current page is gold italic with a gold bar (script.js adds `.is-current`), then a gold "Get in Touch" button (no email). No LinkedIn/social links anywhere on the site. Scrolled state: dynamic JS-driven background that samples the body gradient (no border). Desktop padding `14px 0 42px`, mobile `10px 0 32px`.

2. **Hero** — Full-viewport with animated intro sequence using **Inspire Change logo** (`Photos/Envision Logo - Inspire Change.png`):
   - Single image with `filter: invert(1)` + `mix-blend-mode: screen` for dark background rendering
   - **Polygon clip-path** used instead of `inset()` to independently control bracket visibility vs "Inspire Change." hiding:
     - Initial: `clip-path: polygon(0 0, 100% 0, 100% 78%, 60% 78%, 60% 100%, 0 100%)` — L-shaped: full height on left (brackets visible), clips bottom-right (hides "Inspire Change.")
     - Reveal: 78% values animate to 100%, collapsing the notch to show full logo
   - **Phase 1 (0–15%)**: Logo fades in centered, scaled from 0.7→1.0, polygon hides "Inspire Change."
   - **Phase 2 (22–30%)**: Polygon animates to reveal "Inspire Change." tagline
   - **Phase 3**: Gold shimmer sweeps across full logo (`logo-shimmer` 1.75s at 1.63s delay, overlay blend mode)
   - **Phase 4 (56–71%)**: Logo drifts down from center to watermark position above ticker (`top: 50%` → `calc(100% - 65px)`), shrinks to 80% (so it sits inside the gold halo) and fades to 6% opacity
   - **Phase 5 (after animation ends)**: JS creates a separate `.inspire-boost` element (cloned logo image with `clip-path: polygon(58% 78%, 100% 78%, 100% 100%, 58% 100%)`) that isolates just the "Inspire Change." text at 0.30 opacity — brighter than the 0.06 watermark but dimmer than normal text. Must be a separate DOM element outside `.hero-logo` because parent opacity (0.06) caps all children.
   - **Hero text** fades in staggered at 4.0s, 4.3s, 4.6s (`hero-text-in` keyframe with scale+translateY)
   - Full animation: 6s `logo-intro` keyframe
   - Tagline: "Fundraising That Inspires Change." (changed from "Moves People"), subtitle, three CTA buttons (Partner With Us, Launch Your Campaign, Join a Team Near You)
   - Background: textured charcoal with vignette, subtle gold glow, faint crosshatch texture
   - Desktop hero padding: `70px 20px 0` (reduced from 100px for better vertical centering)
   - **City ticker** at bottom of hero (not a separate section): gold gradient bar with scrolling city names + year labels (Ottawa 2014, Toronto 2016, Vancouver 2017, Mississauga 2018, Calgary 2018, Edmonton 2020, Halifax 2023, Windsor 2024, Denver 2026, Houston 2026, Dallas 2026, Montreal 2026, Tampa 2026). Ottawa uses `.ticker-item--highlight` (navy pill) as the founding office. Mississauga keeps its own ticker entry (2018) but shares the Toronto / GTA card everywhere else. Bar has `box-shadow` glow for softened edges.
   - **Save states**: `index-new-logo.html` + `style-new-logo.css` preserve the previous [ENVISION] CSS text logo version

3. **Impact Stats** — 4-column grid (12+ Years, 500K+ Donors, 16 Offices, 10+ Partners); 2 × 2 compact grid on phones. Count-up animation via IntersectionObserver + requestAnimationFrame with ease-out cubic. Full-width curved gold glow bleed from ticker above via `::before` pseudo-element using `radial-gradient(ellipse)`.

4. **Curved Divider: Stats → Locations** — Gold SVG stroke curve (concave up) with horizontal `linearGradient` fading to transparent at edges. Frames the top of the locations section.

5. **Locations Near You** — 10 city cards as `<a href="join.html#city-...">` links in a 4-column grid with real photos. Above 768px the grid is 8 columns with cards spanning 2, so a partial last row is centered (same technique as the Join page grid). Each card has a photo, gradient scrim overlay (`::before` with `:has(img)` selector), and city name label. Cities: Ottawa (Founding Office badge), Toronto / GTA (includes Mississauga), Vancouver, Calgary, Edmonton, Halifax, Windsor, Denver, Houston, Montreal. Cities without a photo yet get a `.no-photo` navy/gold fallback (see Location Photo Fallback). Background set to `transparent` so body gradient shows through. On **mobile (<=768px)**: converts to a 3D horizontal auto-scrolling carousel (see Mobile Carousel section below).

6. **Curved Divider: Locations → Paths** — Gold SVG stroke curve (convex down) with same horizontal gradient fade. Frames the bottom of the locations section.

7. **Audience Path Cards** — "How Can We Help You?" heading with stationary gold radial glow behind it (`.paths-glow` class, `mix-blend-mode: screen`, 1000x250px ellipse). 3 cards with updated labels and brightened backgrounds (`rgba(255,255,255,0.055)`, border `rgba(255,255,255,0.09)`):
   - For Directors → Partner With Us → `partner.html`
    - For Individuals → Join a Team Near You → `join.html`

8. **Footer** (v2, 2026-12-10, identical on every page, `.site-footer.sf`): top row = logo only on the left (the tagline was removed to keep it clean), "Get in touch" right (email in the display font (halved 2026-12-10) + gold "Contact Us" button → contact.html); then three columns: Explore (Home, Partner With Us, About Us, Meet the Team, Join a Team, Apply Now), Canada (8 offices, Ottawa tagged "Founding office") and United States (Denver, Houston, Dallas, Tampa), each office linking to `join.html#city-…`; bottom row © 2026 + "Website by Oliver Beatty". No Follow Us / social links (removed at Ollie's request). When adding or removing an office, update the footer lists on all six pages too.

### Visual Progression Effects
The homepage uses several layered techniques to create a sense of scroll progression:
- **Body gradient**: Long `linear-gradient` from charcoal (#1C1C2E) through deep navy shades to near-black (#080815). Sections have transparent/minimal backgrounds so the gradient shows through.
- **Gold curved dividers**: Thin gold SVG stroke curves above and below the Locations section. Strokes use horizontal `linearGradient` (transparent → 0.5 opacity gold → transparent) so edges fade naturally with no hard lines.
- **Stationary gold glow**: Radial gradient ellipse behind "How Can We Help You?" heading using `.paths-glow::before` with `mix-blend-mode: screen`.
- **Curved ticker glow**: Full-width `radial-gradient(ellipse)` below the gold ticker bar, creating a curved fade rather than a flat line.
- **Dynamic scrolled nav**: JS samples the body gradient at current scroll position for seamless color matching (no border, no backdrop-filter — just gradient-matched background).

### Removed from Homepage (moved to sub-pages)
- Charity Logo Wall (logos still in `Charity Logos/` folder, not displayed anywhere currently)
- How It Works / About section (content reworked into `about.html`)
- Team Section (moved to `team.html`)
- Testimonials (moved to `about.html`)

## Sub-Pages

### about.html (redesigned 2026-12-05 to match the client-facing pages)
- `<body class="about-page about-v2">`; no `.about-content-wrapper` any more.
- Dark hero (`.ab-hero`, `.ab-hero-grid`): left (no logo; it doubled up with the nav) "Built on conversations. **Driven by causes.**" + the Our Story paragraph; right two overlapping Gala photos (`.ab-ph--main` `gala-photo.jpg`, the candid celebration shot Ollie added Dec 2026; `.ab-ph--inset` SLA3497 award, 54% wide), gentle parallax. The headline is the largest thing on the page (up to 3.9rem); the story paragraph is 1.14rem off-white with its bold phrase in gold.
- `.light-zone#about-content` with the curved gold edges:
  - `.ab-values--strip`: "What we **stand for.**" as one compact row of four (`.ab-v`: navy icon circle + title + one short line drawn from the old value text; 2 × 2 on phones).
  - `.ab-closing`: `.ab-team-panel`, a navy panel linking to team.html (gold rings, the same seven-headshot strip as the team page as decorative spans `.team-faces--panel`, gold pill "Meet the Team →"), then "Ready to work **together?**" and three navy link cards (`.ab-links`, 3 across, stacked on phones): Launch an Office → contact.html?reason=partner, Partner With Us, Join a Team.
- Old `.about-values*`, `.about-value`, `.charity-final*` usage on this page is gone (CSS left in place).

### team.html (Complete)
Meet the Team page with:
- `<body class="team-page">` for page-specific styling (body-level navy gradient, JS nav color stops)
- **Page Hero**: small gold "Our leadership" label, "Meet the *Team*", then `.team-faces`: an overlapping row of the seven headshots (each face is a `.team-face-pic` circle that clips the photo, so all are identical in size and rim; `.team-face-name` shows on hover; each links to its card, ids `team-john`, `team-aidan`, `team-oliver`, `team-michael`, `team-krystal`, `team-osama`, `team-megan`). The "people crazy enough…" subtitle was removed 2026-12-05.
- **`.team-paths-wrapper`**: Wraps both `.team-section` and `.paths-section` in a single div so radial gradient overlays (vignette, gold glow, teal glow) span both sections seamlessly — eliminates the visible seam that occurred when overlays were on separate elements. Both sections have `background: transparent` so the body gradient + wrapper overlays show through.
  - `::before` pseudo-element creates a dark navy veil (200px) that fades the page-hero into the team section
- **Featured Team** (`.team-featured`): Side-by-side photo + bio cards for:
  - John MacInnis — CEO & Founder (`Photos/John MacInnis.png?v=2`) — founder-story bio ("Sales showed me…"), quote "Inspire Change."
  - Aidan Hughes — Chief Operating Officer (`Photos/Aidan Hughes.jpg?v=2`, new studio headshot Dec 2026, cropped square 800px) — new bio (record-setting fundraiser and director; growth, strategy and technology; love for the charities; support), quote "Macro patience, micro speed."
  - Oliver Beatty — Director Liaison & Analytics (real photo: `Photos/Oliver Beatty.png`) — full bio + quote ("Fear in the face of adversity...")
  - Michael Beatty — Payroll & Administration (`Photos/Michael Beatty.png`) — door-to-door fundraiser since 2016 bio, quote "Life is a lot easier if you always do what you say you're going to do."
  - Krystal Shannon — Director of Strategic Partnerships (`Photos/Krystal Shannon.jpg?v=2`, cropped from a phone screenshot to 800px) — "first point of contact" bio (ten years), quote by Angela Davis
  - Osama Qamrul — Chief Growth Officer (`Photos/Osama Qamrul.jpg`, 800px from the square studio PNG, added 2026-12-10) — two-paragraph bio (16+ years, teams across Canada and the U.S.; relationships, developing leaders), quote "Sustainable growth starts with people…"
  - Megan White — Campaign Coordinator (real photo: `Photos/Megan White.jpg`)
  - Even-numbered cards use `flex-direction: row-reverse` for alternating layout
  - Each has circular photo (200px, gold border), bio text, and italic quote. Photo framing is set per image with inline CSS variables `--photo-pos` (object-position), `--photo-zoom` (scale) and `--photo-origin` (transform-origin) — defaults are centered, no zoom
- **CTA Section**: "Curious About Careers?" (sits ~130px below the last card) with editorial two-column layout (`.team-cta-row`):
  - "For Fundraisers" → Join a Team Near You → `join.html`
  - "For Leaders" → Launch an Office → `partner.html`
  - Gold top border with animated reveal on hover (`::before` width 0→100%)
  - Mobile: stacks single column, leaders first (CSS `order` swap)
- Shared footer + nav with visible nav-links

### partner.html (Redesigned 2026-12-02, client-facing; live since 2026-12-10)
Charity-facing campaign approach page. The old director content (hero "Better Pay, More Support, Less Work.", "The deal is simple." grid, What You Get list, Open Positions card, "Not a Director?" CTA) was removed at Ollie's request; it is in git history before this change (commit 61f7982). Director openings still show on the Join page city views (`directorOpenings`).
- `<body class="partner-page partner-v2">`. Nav is now just Partner With Us · Join a Team on every page. Dark split hero (`.pw-hero`): left "Face-to-face fundraising / for **ongoing giving.**" (two lines, highlight at 700 weight) + one line + gold CTA; right three channel link rows (`.pw-hero-channel`, icon + name + one line + arrow) linking to `#street-fundraising` etc.; faint breathing gold rings (`.pw-hero-arc`) behind; under it a full-width numbers strip (`.pw-hero-stats`).
- Then one `.light-zone#campaign-approach` straight to the footer (no `.partner-content-wrapper` any more):
  - `.pw-intro` (`.pw-intro-split`): "How we run your campaign." text left (one-sentence summary; full approach text in `<details class="pw-more pw-more--big">`, a pill button "Read our full approach"), right a cluster of 3 overlapping photos (`.pw-ph--a/b/c`; a (Calgary summer selfie) is shown mirrored via `scale: -1 1`, zoomed 115% and slid left with `translate`; b is `featured-sos-booth.jpg` from the Featured Photos folder, framed `39% center` on the group; c is `featured-stc-peace.jpg` (Featured Photos, three fundraisers) in a landscape 4:3 frame, 46% wide; layout: a top-left 64%, b top-right 38%, c 44% at the bottom bridging both and overlapping their corners; Ollie prefers overlapping over a spaced-out stagger) with gentle parallax.
  - `.pw-loop#how-it-works`: heading "Our channels and how they work.", equal-width photo tabs (`.pw-tab-thumb` + name + one line; 3 × 296px grid on desktop), then `.pw-orbit-layout`: the ring graphic (`.pw-cycle`, channel photo in the middle (street photo framed `60% 55%` so the group and archway sit centred), numbered nodes, orbiting gold dot) with three step cards around it (`.pw-card--plan` above, `--review` lower-left, `--train` lower-right, hairline connectors to the nodes; stacks on phones). Faint gold ripple rings (`.pw-ripples`, fading out downward) sit behind the ring with a slowly turning dotted ring between the inner and outer rings (own gradient `#pw-ripple-dash-g`, ~15% stronger than the solid rings) (Ollie prefers it there; a script-drawn arch through the cards was tried and rejected); hidden on phones. (Corner text notes were tried and removed.) Each card holds one `<p data-channel>` per channel; only the active one is displayed, so cards size to their text. Cards have the icon beside the title and a soft gold top edge that extends on hover. Review text is the same for every channel ("We track internal performance metrics, run regular audits and provide oversight to keep quality consistent throughout your campaign."). Below, `.pw-full` shows the selected channel's full write-up (`.pw-full-text`, ids `street-fundraising` / `door-to-door-fundraising` / `retail-fundraising` = deep-link targets; script.js opens the matching tab from the hash): each has a navy side panel (`.pw-full-side`: channel name, then a call-to-action box `.pw-side-cta` (vertically centred in the space under the name) "Planning a street / door-to-door / retail or private-site campaign?" + "Let's talk" button; the "What we track" list was removed 2026-12-05). The panel is masked so the cream text side curves into it (concave), with the gold hairline drawn by `.pw-full-body::before`; on phones the curve is on the panel's bottom edge) and the text with a gold drop cap. (The leafy `.pw-sprig` vines were tried and removed; their CSS is unused.) Every `[data-channel]` element in `.pw-loop` is switched by the tabs. The Retail tab thumbnail and ring photo use `booth-save-the-children.jpg`, matching the homepage Retail card.
  - `.pw-promise`: open, box-free section (a break between the full-approach card and the closing panel): small gold rule-and-dot mark, h2 "Our promise to you and our donors: **we never compromise on donor quality or ethical fundraising.**", then one paragraph (routine audits and training oversight; clear explanation, transparent conversation about their contribution, **freedom to decide without pressure** in bold). (A button under it was tried and removed; the closing panel below is the ask.)
  - `.pw-closing`: reuses the homepage `.closing-panel` (smaller here: 960px wide, 360px tall) (same Gala photo as the homepage, SLA3347, mirrored and framed the same way) + `.closing-links` (Join a Team, Meet the Team).
- Old `.partner-details*`, `.partner-spotlight*`, `.channel-detail*` CSS is now unused (left in place).

### charities.html (merged into partner.html, 2026-12-05)
Launch a Campaign was merged into Partner With Us. `charities.html` is now a tiny redirect page (meta refresh + `location.replace`, noindex), and `_redirects` (Netlify, repo root) 301s `/charities.html` and `/charities` to `/partner.html`. Its numbers (12+ years, 500,000+ donors, 16 offices) moved into the Partner hero (`.pw-hero-stats`, count-up via the shared `.stat-number` counter). The old charity-page CSS (`.charity-*`) is unused. The page name "Partner With Us" may change after Ollie checks with the Director of Strategic Partnerships.

### join.html (Complete)
Interactive city explorer page for team recruitment:
- `<body class="join-page">` — custom dark navy gradient (transitions to dark faster than other pages)
- **Page Hero**: Dual-state hero — landing shows "Join a team **near you.**" (Outfit 400 with a 700 gold highlight, like the Partner hero; subtitle "Twelve cities across Canada and the United States. Pick yours to meet the team.") + 5 static team photos from `Photos/Company Team Photos/Join a Team Landing Photos/`. When city selected, hero transforms to city skyline photo with Ken Burns zoom, city name + tagline overlay.
- **`.join-content-wrapper`**: Same radial gradient overlay pattern as partner/team/about pages. `::before` navy veil for seamless hero blend.
- **City Selection Grid** (`.join-explorer`): 12 city cards in 4-column grid (`max-width: 1200px`). Each card: skyline photo, gradient scrim, city name + metadata (region, est. year). Bouncy hover (scale + translateY + gold border glow). Cities: Ottawa (2014, founding), Toronto / GTA (2016, includes the Mississauga office), Vancouver (2017), Calgary (2018), Edmonton (2020), Halifax (2023), Windsor (2024), Denver (2026), Houston (2026), Dallas (2026; same agency as Houston, so the two descriptions are similar but Dallas is not described as run alongside Houston), Montreal (2026), Tampa (2026, "our first U.S. coastal office"; photo since 2026-12-10 is a free-licence Wikimedia Commons photo by Ajay Suresh, CC BY 2.0, top clouds cropped off, 2400px; the licence requires the credit, which shows in the banner corner via the city `credit` field and `.page-hero-city-credit`). City copy lives in `cityData` / `cityOrder` in script.js. Toronto and Calgary banners (since 2026-12-10) are free-licence Wikimedia Commons photos (`Location Photos/… - banner.jpg`, credited via `credit`), while their sidebar and Join grid cards keep the original photos (`thumb`). A city can set `bannerPos` (e.g. Windsor `center 35%`) to move the city-page banner crop (all sizes) and `bannerDesk` for the desktop banner only (applied via the `--banner-desk` CSS variable). Since 2026-12-10 the desktop city banner is a little taller (`padding-top: 150px`, about 289px at 1280; trimmed so the card Apply Now shows on landing) so more of each photo shows.
- **City Detail View** (`.join-detail`): Two-column layout — left sidebar (220px sticky, scrolls) with the other 9 city thumbnail cards + "Join a Team Near You" label; right main panel with team info card, 6-photo collage (3x2 grid), Apply Now + View All Cities CTAs.
- **Photo Collage**: 6 photos at a time (rotation: one tile swaps every 2.8s; tiles take turns in shuffled rounds with the most recently changed tiles held to the end of the next round, so each photo stays up ~14s+; swaps preload + decode the next photo, then fade photo and blurred backdrop together via `.swapping`; `collageGen` invalidates timers from a previous city visit) drawn from the `teamPhotos` list in script.js (`Photos/Company Team Photos/` — Calgary, FLARE, Vancouver, WM Vancouver and 2026 Gala folders; Ollie's drop folder is spelled "WM Vanvouver", the site copy is "WM Vancouver"). New phone-export photos with messy names (e.g. `uuid=…&code=001…`) are copied in as `flare-<first 8 of uuid>.jpg` in a 3-column CSS grid (210px rows, 12px gap). Images use `object-position: center 22%` so portrait shots keep heads in frame. Photos that need a different crop are listed in `photoFocus` (script.js, next to `teamPhotos`) — e.g. tall selfies with faces low in the frame use `center 50%`–`65%`; `setCollagePhoto()` applies it. A `photoFocus` value can also be an object: `{ fit: true }` shows the whole photo (object-fit: contain) over a blurred copy of itself (`.join-collage-item.is-fit::before`, `--fit-bg`), and `{ fit: true, zoom: 1.4 }` zooms partway back in, anchored at `pos` (default top centre). **Add new photos as web-sized copies** (≈1600px long edge, JPEG ~80% — e.g. `sips -Z 1600 -s format jpeg -s formatOptions 80`), never the 5–17 MB camera originals. Runtime filename-based dedup prevents same image from different paths. 30-second cooldown on removed photos before re-entering pool. Fisher-Yates shuffle for randomized order.
- **Transitions**: Grid → detail (fade out/up → fade in/up with staggered sidebar + collage entrance). City swap via sidebar (crossfade main panel). Detail → grid via "View All Cities" button.
- **Browser History**: `pushState`/`popstate` for proper back/forward navigation between grid and city states. URL hash deep linking (`#city-ottawa` etc.).
- **CTA Section**: "Looking for Other Opportunities?" with editorial two-column layout (reuses `.team-cta-row`): For Directors → Partner With Us, For Charities → Launch a Campaign.
- **Nav Contrast**: When city photo hero is active, `body.join-city-active` adds heavier text-shadow on nav links and drop-shadow on logo/hamburger for readability over photos.
- Shared footer + nav with visible nav-links

### contact.html (Get in Touch, two forms since 2026-12-10)
- `<body class="partner-page apply-page">`. Hero "Let's get *in touch.*" + "Choose what you're reaching out about and we'll get it to the right team."
- **Three options** (`.contact-chooser`, `.contact-choice` buttons): the big title is the audience (For Fundraisers · For Charities · For Directors) and the small gold line above is the action (Join a Team · Launch a Campaign · Launch an Office). Each card has an icon circle. With no `?reason=` the page shows only the three cards and "Choose an option above to continue." (no form until someone picks). Clicking one reveals its form, scrolls to it and rewrites the URL to `?reason=team|charity|partner`. Links pass `&city=Name` to preselect City Applying To (the Join page Apply Now / Apply for Directorship buttons do this per city).
- **Application form** (`name="apply"`, `#apply-card`): fundraisers and directors. Same fields as before (names, city of residence, City Applying To (12 cities), email, phone, preferred contact, file upload, notes). A hidden `applying_as` field (first in the form, so first in the email) is set by the chosen option to "Rep" or "Director"; the intro paragraph changes with the option.
- **Charity form** (`name="charity"`, `#charity-card`, separate Netlify form so it can notify a different inbox): First Name*, Last Name*, Organization Name*, Email*, Phone, Desired Outreach (National / Provincial / regional), Preferred Method of Contact, Notes & Questions. No location picker or attachments (low barrier; those come up in the first conversation). Submit "Send Enquiry".
- Validation (required fields + email format) runs on both forms (script.js).
- Cache busters: see "Start Here → Workflow" (currently `?v=132` on every page)

## Navigation — Unified Across All Pages

**Homepage (`index.html`)**:
- Nav has only Inspire Change logo image + hamburger toggle (no visible nav-links)
- Dropdown uses class `dropdown-audience-links` with labels: Partner With Us, Launch Your Campaign, Join a Team Near You

**Sub-pages (about, team, partner, charities, join, contact)**:
- Nav has Inspire Change logo image + visible nav-links (Partner With Us, Launch a Campaign, Join a Team) + hamburger toggle
- Nav-links use `margin-left: auto` to push right; `.nav-links ~ .menu-toggle { margin-left: 0 }` scoped to `@media (min-width: 769px)` so hamburger stays far-right on mobile when nav-links are hidden
- Dropdown panel with full navigation links

## Mobile Hero Layout (<=768px)

The mobile hero uses a different layout strategy from desktop:
- **Hero**: `height: 100dvh`, `padding: 60px 20px 0`, `overflow: hidden`
- **Hero content**: `justify-content: center` with `padding-bottom: 60px` — centers text/buttons vertically
- **Ticker**: `position: absolute; bottom: 0; left: 0; right: 0; width: 100%` — pinned to bottom of hero, no `100vw` (avoids horizontal overflow on mobile Safari)
- **Important**: Do NOT use `overflow-x: clip` on mobile hero — causes blank ticker on real Safari. Do NOT use `width: 100vw` on mobile ticker — causes horizontal overflow/blank bar on right side.

## Mobile Locations Carousel (<=768px)

The locations grid converts to a 3D horizontal auto-scrolling carousel on mobile:
- Items duplicated in JS for seamless infinite loop
- Auto-scroll at 0.52px/frame
- Loops back when reaching `originalSetWidth + 80` threshold
- Manual swipe override: detects horizontal touch (dx > dy), pauses auto-scroll, resumes 800ms after touchend
- 3D transforms: `rotateY` (±30deg), `translateZ` (-50px at edges), `scale` (1.1 center → 0.7 edges)
- Opacity: 1.0 center → 0.3 edges
- CSS `mask-image` gradient fades edges left/right
- CSS `perspective: 800px` on container, `transform-style: preserve-3d` on items
- Hover transforms disabled on mobile via CSS `!important`
- `reveal-children` stagger overridden with `opacity: 1 !important` so duplicated items are visible

## Key JavaScript Features (script.js)

- **Dynamic nav color**: On scroll > 60px, adds `.scrolled` class and samples the body gradient at the current scroll ratio to set a seamless background color. Uses page-specific gradient stops: navy-based for `body.team-page`, `body.partner-page`, or `body.about-page`; charcoal-based (darkened to match vignette overlay) for homepage/default. Background is a `linear-gradient(to bottom)` that fades to transparent at the bottom edge.
- **"Inspire Change." watermark boost**: After 6.1s (via `setTimeout`, NOT `animationend` — pseudo-element animations bubble and cause double-fire), JS creates a `.inspire-boost` element — a cloned logo image with `clip-path` isolating just "Inspire Change." text — appended to the hero container (not inside `.hero-logo`) so it isn't capped by parent's 0.06 opacity. Uses `getComputedStyle(heroLogo)` to copy the exact computed position (top, left, transform, width) from the hero-logo after its animation fill-mode completes — ensures perfect alignment on both desktop and mobile. Fades in to 0.30 opacity. Includes `querySelector('.inspire-boost')` guard to prevent duplicates.
- **Dropdown panel**: Creates overlay dynamically, open/close with toggle button, closes on overlay click or link click
- **Scroll reveal**: IntersectionObserver with `.reveal` and `.reveal-children` classes, staggered delays via nth-child (up to 12 children). Threshold: 0.05, rootMargin: -20px (lowered from 0.15/-40px for better mobile triggering)
- **Stats counter**: requestAnimationFrame with ease-out cubic curve, triggered by IntersectionObserver
- **Mobile locations carousel**: 3D horizontal auto-scroll with manual touch override
- **City ticker**: Duplicates innerHTML for seamless CSS animation loop
- **Location photo fallback**: At the top of script.js — any `.location-card`, `.join-city-card`, `.join-sidebar-card` or `.page-hero-city-bg` image that 404s gets `.no-photo` on its parent (hides img, shows navy/gold gradient). Adding the file to `Location Photos/` fixes it with no code change.
- **Socials**: LinkedIn only (`https://ca.linkedin.com/company/envision-fundraising`). No phone, address or FAQ link on the site. Open follow-ups live in `CHANGES-NEEDED.md`.
- **Apply form** (`#apply-form`): File upload with DataTransfer API (add/remove multiple files), drag-and-drop support, client-side validation (required fields + email format), scrolls to first error on invalid submit

## Key CSS Patterns

- CSS Custom Properties for all design tokens
- Body-level `linear-gradient` for page-wide color drift (sections use transparent backgrounds)
- SVG stroke curves with horizontal `linearGradient` for edge-faded dividers (no hard lines)
- `radial-gradient(ellipse)` for curved glow effects (ticker bleed, paths heading glow)
- `mix-blend-mode: screen` on `.paths-glow::before` for natural gold glow blending
- `:has()` selector for conditional location card styling (gradient scrim when img is present)
- `mask-image` / `-webkit-mask-image` for mobile carousel edge fading
- `perspective` + `transform-style: preserve-3d` for 3D carousel
- `will-change: transform, opacity` for GPU acceleration on carousel items
- `scroll-snap-type: none` on mobile carousel (auto-scroll handles positioning)
- `backdrop-filter: blur()` on dropdown panel
- Scrolled nav: dynamic JS-driven background (no border/blur/shadow — seamless gradient match)
- Hero intro animation: `logo-intro` (6s, polygon clip-path reveal + drift), `logo-sheen` (2.7s at 1.5s delay; the `.hero-logo::after` chrome-style silver glint (dark blue-silver edges around a white streak) is masked to the logo PNG so only the letters catch the light, no box), `hero-text-in` (staggered at 4.0–4.6s)
- `clip-path: polygon()` animation for progressive logo reveal — L-shaped polygon hides bottom-right ("Inspire Change.") while keeping left (brackets) fully visible, then collapses notch to reveal
- `filter: invert(1)` + `mix-blend-mode: screen` on hero logo img and nav logo for dark background rendering
- `mix-blend-mode: overlay` for hero logo shimmer effect
- Footer Pages-row link hover: `scale(1.08)` with centred transform-origin + gold underline
- Location cards as `<a>` elements linking to `join.html`
- **Wrapper div pattern** (`.team-paths-wrapper`, `.partner-content-wrapper`): When radial gradient overlays must span multiple sections seamlessly, wrap them in a single parent div with overlays on the parent and all sections set to `background: transparent`. Prevents visible seams at section boundaries (CSS backgrounds are confined to their element's bounding box).
- **Editorial CTA pattern** (`.team-cta-row` / `.team-cta-block`): Two-column grid of link blocks with gold top border that animates to full width on hover via `::before` pseudo-element (desktop). On phones each block gets a gold left edge, a faint warm glow fading to the right, and a round gold arrow button on the right (still open, not a boxed card). Used on join, team and contact.
- **`.inspire-boost`**: Separate DOM element for selectively boosting opacity of part of a watermark logo. Uses `clip-path: polygon()` to isolate specific text. Must be outside the parent element whose opacity is capped by animation. Position set by JS via `getComputedStyle()` (no static CSS positioning).
- **Wrapper div pattern** also used on about.html (`.about-content-wrapper`) — all three sub-page content areas share the same radial gradient overlay approach.
- **Buttons (trial 2026-12-05)**: `.btn-gold` is a burnished gold gradient pill (#E2C077 → #D3A757 → #BB8C3C, halfway between the first trial and a darker one) (inset highlight, warm shadow, light sheen sweep on hover) and `.btn-outline` is a pill too. The flat `#D4A84B` square buttons are the old look; the trial lives in one labelled block at the end of style.css ("GOLD BUTTON v2"), so deleting that block reverts it.
- Three responsive breakpoints: 1024px (tablet), 768px (mobile), 480px (small mobile)
- **Hero mixed-weight treatment** (`.hero-mixed`): About, Team, Partner pages use lighter base weight (400) with bold gold highlight (800) + subtle radial gold glow via `::after` pseudo-element. Uses `:has(.hero-mixed)` selector on `.page-hero` for glow + reduced padding. Creates editorial contrast vs the heavy 900-weight used on Join/Contact pages.
- **Apply form styling** (`.apply-*`): Dark card form with custom select circles (`.select-circle`), drag-and-drop file upload area, gold focus borders, validation error states. Custom select dropdown arrow via SVG data URI.
- **Photo collage dedup**: Runtime filename-based deduplication in `initCollage()` prevents same image from different paths appearing. 30-second cooldown on removed photos before re-entering the pool.

## Charity Partners & Links

| Charity                     | URL                                       | Logo File                          |
|-----------------------------|-------------------------------------------|------------------------------------|
| Save the Children           | https://www.savethechildren.ca/           | Save the Children Logo.png         |
| Amnesty International       | https://amnesty.ca/                       | Amensty International Logo.png     |
| Oxfam Canada                | https://www.oxfam.ca/                     | Oxfam Logo.png                     |
| CARE                        | https://www.care.org/                     | CARE Logo.png                      |
| Children Believe            | https://childrenbelieve.ca/               | Children Believe Logo.png          |
| Hope and Healing Int'l      | https://www.hopeandhealing.org/           | Hope and Healing Logo.png          |
| SOS Children's Villages     | https://www.soschildrensvillages.ca/      | SOS Children's Villages Logo.png   |
| Trillium Health Partners    | https://trilliumhealthpartners.ca/        | Trillium Health Partners Logo.jpg  |

**Note:** Charity logos are NOT shown anywhere: Envision is limiting charity branding on the site (logo row removed Dec 2026). Trimmed copies remain in `Charity Logos/web/` in case that changes.

## Pending / In Progress

### Placeholder Content to Replace
- Supporting team grid section removed — all team members now in `.team-featured` cards

### Logo Situation
- All logos now PNG except Trillium (still .jpg)
- Logos are not displayed anywhere currently — the charity logo wall section was removed from the homepage
- Some logos renamed from earlier versions (Oxfam Canada → Oxfam, CARE Charity → CARE, Children Believe now .png)

## User Preferences
- This chat is used for requests, troubleshooting, questions, and creative discussion simultaneously
- Prefers iterative visual refinement — likes seeing changes and adjusting
- Warm, mission-driven but visually sophisticated aesthetic
- No frameworks — clean multi-page HTML/CSS/JS
- Team bios are now sincere and specific (written with Ollie), not the old jokey placeholders

## Director Openings (Open Positions)
- **Join page**: `directorOpenings` object in script.js (next to `cityData`) lists hiring cities (currently Ottawa and Vancouver; Halifax removed 2026-10-05 once its team was filled) with a per-city lead paragraph. `renderCityContent()` fills `#spotlight-city-name`, `#spotlight-lead`, `#spotlight-meta` and toggles `.active` on `#detail-city-spotlight`. Add/remove a city by editing that object only.
- **Partner page**: no longer lists openings (director content removed 2026-12-02).
- No hourly pay is shown anymore (pay chips removed 2026-10-05); "What You'll Get" says "Competitive pay that rewards performance". The old `.partner-spotlight-pay` / `.join-city-spotlight-pay` CSS is unused.
- Ottawa has no active office right now but stays listed (founding city, Director opening to relaunch it).

## Phone-only edits (from 2026-12-05)
Desktop is approved and locked. All further layout changes go inside phone media queries (see the "PHONE ONLY" blocks at the end of style.css) and must leave desktop unchanged.
- Homepage on phones: stats 2 × 2; channel cards are a swipeable row (80% wide, scroll-snap, `.channel-dots` built by script.js, hidden on desktop); "Every campaign, every shift" is 2 × 2; growth year list is a two-column grid with the 2026 row spanning both.
- Partner: channel order everywhere is Door-to-Door, Street, Retail (Door-to-Door is the default tab). Partner on phones: hero channel rows become three small tiles; channel tabs three across (photo + name); the ring becomes a 16:9 photo banner (ring, nodes and ripples hidden); Plan/Train/Review share one card as a numbered timeline (gold line linking the icons, text indented under each title); each full write-up shows its first paragraph plus a "Read more" button (`.pw-readmore`, added by script.js, hidden on desktop); "Show less" holds the button in place as the text collapses, then glides (650ms ease-out, rAF with `behavior: "instant"` steps because html has `scroll-behavior: smooth`) so the button sits just under the nav with the promise section below.

## Client-Facing Light Redesign (started 2026-12-02; LIVE on envisionfundraising.ca since 2026-12-10)
Goal from client feedback: make the landing page (and Partner / Launch a Campaign) more client-facing, using a lighter look while keeping Meet the Team, Join a Team and the city pages exactly as they are.
- **Pattern — "dark frame, light content"**: nav, hero and footer stay dark; client content sits in a `.light-zone` wrapper (`--light-bg #F7F0E4` warm parchment, navy `--ink` headings, `--ink-soft` body, `--gold-ink #9C7326` for gold text on light). Curved gold edges (`.light-curve--top/--bottom`) join the zone to the dark sections. The SVGs now only draw the gold line: the zone background (faint SVG-noise grain, a warm sunrise glow under the top curve and a matching gold glow above the bottom curve, soft warm washes, deeper cream at the top easing lighter) lives on `.light-zone::before`, masked to the curve shapes with `--curve-mask-top/-bottom` (the mask paths must match the curve SVG paths). Sections inside the zone get `z-index: 1`. A `.section-rail` (built by script.js from `[data-rail]` sections) sits fixed in the homepage left margin (desktop over 1100px): one marker per section, gold fill follows scroll, hover shows the label, click jumps. (Earlier tries with a single edge curve and drifting vines were rejected.) On phones the hero halo top is masked out so it never crosses the logo. A dark section right after a zone needs extra top padding for the bottom curve (`.light-zone + .site-footer`, `.light-zone + .paths-section`).
- **Nav over light (docking arch)**: script.js adds a `.nav-arch` SVG to the nav on pages with a `.light-zone`. When the zone top curve outer edges reach the nav bottom, `.over-light` is set: the nav bottom strip (`--arch-h` 42px / 24px mobile) becomes an arch the same shape as `.light-curve--top`, filled with the sampled page colour, with the gold line. It releases once the bottom curve passes. The nav never changes height (an earlier padding change caused a jitter loop). The 62/70 and 50/70 ratios in `isOverLight` match the curve SVG paths; change them together.
- **Homepage** (photo-led, Dec 2026): `<body class="home-page">` puts the hero + stats in the navy family (lighter navy centre, own nav colour stops in script.js) instead of charcoal. The hero has a `.hero-halo` (gold oval drawn around the headline after the logo intro, echoing the curved edge; gently breathes), and a cream glow rises from the stats band into the curve. Then light zone: `.intro-split` (text + big rounded photo [`featured-calgary-streets.jpg?v=3`, three fundraisers on a Calgary street, framed `center 62%`; now Ollie's own edit "Calgary Streets -  2.jpg" from Featured Photos, with the vape removed] with an overlapping inset [`featured-stc-streets.jpg`, chalk thank-you]; both from the Featured Photos folder, `data-parallax`), `.channel-photo-grid` (Door-to-Door / Street / Retail & Private Sites photo cards — Door-to-Door first since 2026-12-05 to alternate red/gold/red photo colours; photo-specific framing uses `[href$="#street-fundraising"]` etc., not nth-child linking to partner.html anchors; middle card offset; images slide inside frames via `data-parallax-img`), `.standards-panel` (navy rounded panel with corner vignette + curved gold `.standards-arc`s that drift on scroll; 4 short standards with light gold numbers and divider lines that draw in, plus a gold "Start a campaign" button (contact form) in the lower-right corner, `.standards-cta`), `#growth` growth map (smooth, softly filled North America silhouette drawn from a simplified coastline in tools/growth-map.rb, fading out at the edges; hovering a city on the map or in the timeline draws a bold gold route from Ottawa (`.growth-arc-hl`, linked by `data-city`) and enlarges the name; city points placed by real lat/long, gold arcs from Ottawa drawn in founding order, timeline list beside it; regenerate the SVG with `ruby tools/growth-map.rb` and paste it into index.html when cities change), `#talk` closing panel (2026 Gala photo, shown mirrored via `scale: -1 1`, "Let us talk about your campaign" → contact.html?reason=charity, plus two navy Partner / Join link cards with gold arrow circles), then dark footer. The old Locations photo grid and How Can We Help You cards are no longer on the homepage (city photos remain on join.html; the mobile locations carousel code is now unused). Photos come from `Photos/Working Photos/` (Envision own field photos; the Street card image is 104% tall (less zoom) and framed at `70% 60%` to centre the group; the Retail & Private Sites card uses `booth-save-the-children.jpg`; the Door-to-Door card uses a street photo as a placeholder until a real door-to-door photo arrives). Intro headline is "Ongoing giving, built face to face." (Envision says ongoing, not monthly, giving). Channel cards float at different parallax speeds. Parallax uses the CSS `translate` property (not `transform`) so it stacks with reveal/hover transforms. Motion: `.reveal-photo` unmask, softer `.light-zone .reveal` easing, parallax loop in script.js; all respect prefers-reduced-motion. Never use stock images.
- **Partner page**: fully redesigned (2026-12-02): see the partner.html section above.
- Launch a Campaign (charities.html) not yet touched.

## Director links (2026-12-05)
Partner With Us is now charity-facing, so links aimed at directors ("Launch an Office" on About, Join, Team, and the homepage "Run a team?" card) go to `contact.html?reason=partner`, which preselects "Established Office(s) considering partnership". Charity links ("For Charities") go to `partner.html`.

## Contact links and floating button (2026-12-10)
- Link targets: charity CTAs → `contact.html?reason=charity`; director/office links → `?reason=partner` (Join city "Apply for Directorship" adds `&city=`); fundraiser apply links → `?reason=team` (Join city "Apply Now" adds `&city=`, footer "Apply Now"); generic "Get in Touch" (menu) and footer "Contact Us" → plain `contact.html` (choose an option).
- `.float-cta`: a gold "Get in touch" pill fixed bottom-right on every page except contact.html; script.js shows it after ~60% of the first screen and hides it when the footer comes into view or the menu is open.

## Netlify form emails (2026-12-10)
- Netlify copies label text and field names into its notification emails, so required stars are drawn by CSS (`label.is-required::after`), not typed into the label.
- Each form has a hidden `subject` field that script.js fills on submit: "New rep applicant: First Last · City", "New director applicant: …", "New charity enquiry: First Last · Organization".
- Field names chosen to read well in the email: `applying_as`, `preferred_contact`, `desired_outreach`.
