# EXP SCTY 2026 Wrapped

## Ownership and delivery

- Personal at https://expscty.co/your-wrapped embeds https://sg-ideas.github.io/exp-wrapped-2026/ in an iframe. This repository supplies the static frontend. README.md is a short description. There is no package manager, build step, test suite or checked-in deployment workflow.
- Community at https://expscty.co/wrapped is published through Framer. Its editable source, aggregate inputs and publishing procedure are outside this checkout. Compare both public pages before visual changes. Keep the cover link to Community working from inside the iframe.
- Work from current main on a focused branch. Inspect status and diff, preserve unrelated work, run git diff --check and commit only intended files. Record tests and limitations. Confirm Pages source branch, publishing settings and Framer ownership before release. Treat pushes to the publishing branch as potentially live. After an authorised release check Pages and the embedded page separately.

## Personal frontend

- index.html contains markup, layered CSS and vanilla JavaScript. Keep edits local. Check later overrides and media queries before adjusting a rule. Avoid broad formatting, redesigns and new dependencies.
- renderCover handles the booking form and fictional exampleStats. profileValid gates success. startStory assembles optional scenes from stats, ending in a recap. render synchronises theme, landscape, progress and controls. step handles navigation and reset clears story state. Preserve tap, button and keyboard paths.
- Preserve uppercase Barlow Condensed display lettering, DM Sans body copy, monospace labels, cream text, lime accents and scene palettes. Google Fonts load remotely. Landscape, grain, badges, UK map geometry and activity icons live in the HTML. Keep seeded scenery and reduced-motion styling.
- Keep missing metrics distinct from zero. Retain partial route counts, estimated distance, ascent and time, destination filtering and LAAX-only profiles. Check the hard-coded 18-hike ceiling against the booking dataset contract before changing it. Higher counts currently trigger the unavailable state.
- createStoryImage draws a separate portrait PNG. Preserve artwork proportions and 250 px top and 300 px bottom safe areas. setupShare supports native sharing and download. Check both independently of screen layout.

## Data protection

The UI references Luma approved bookings. These are estimates, not verified attendance. Import jobs, route calculations and database definitions are absent here. Verify provenance before changing totals or labels.

The form sends a trimmed email in a JSON POST to Supabase Edge Function wrapped-lookup with a public API key, no credentials, no referrer and no caching. The reviewed v2 function checks the GitHub Pages origin and key, validates and normalises input, calls wrapped_lookup_server with server credentials and selects response fields. JWT verification is off. Origin checks, a public key and throttling do not verify mailbox ownership. Distinct not_found responses can reveal booking membership. Flag this risk before expanding access or returned data. Review ownership verification with the project owner.

- Keep privileged keys and database access server-side. Preserve the response allowlist, throttling and no-store behaviour. Never relax origin checks for local testing.
- Keep profiles in memory. Never log, persist, commit or put emails, attendance records or lookup responses in URLs, analytics, screenshots or fixtures. Use fictional data only. Avoid live lookups and production writes during QA.
- Confirm RPC permissions, rate limits and import rules separately before backend work. Do not assume the frontend deploy updates Supabase.

## Regression checks

1. Serve from the repository with `python3 -m http.server 8000 --bind 127.0.0.1`. Open http://127.0.0.1:8000/ for the login screen or append `?preview=1` for the fictional story. The Framer PersonalWrapped component forwards only this flag. Mock the endpoint locally for ok, invalid, not_found, throttled, malformed and network failure cases.
2. Test 320×568, 390×844, landscape and desktop. Check width 600 and height 700 breakpoints, desktop rules from 701 px in both dimensions, browser chrome, keyboard, reduced motion and font fallback. Check long labels, clipping, progress, map controls, final sharing, back and restart.
3. Use `?story-safe-preview=1` for the fictional export overlay. Check actual PNG and mobile sharing with synthetic data. For UI work compare both live experiences on mobile and desktop, including iframe sizing. Report any untested surfaces.

After reviewing any inline JavaScript edit, run `python3 update_csp.py` and commit the updated index.html hash. Verify the cover renders in a browser. A stale hash blocks the app.
