# Update & Sync — how this repo stays current

## The rule

**Every screener update made in Muse is pushed to this repo in the same session.**
When Bhupesh asks Muse to change the screener (new filter, new tab, scoring fix,
data refresh), Muse:

1. Applies the change to the **Top 1% Screener Space** (always-current version,
   auto-refreshes weekday evenings IST after NSE close).
2. Rebuilds the single-file **`Top1_Screener.html`** snapshot with the same change.
3. Copies it to `~/workspace/screener-repo/index.html`.
4. Pushes `index.html` (plus `README.md` / docs / workflow if they changed) to
   **`bhupesh-debug/Screener`** on `main` via the GitHub connector snapshot push.
5. GitHub Actions (`.github/workflows/pages.yml`) redeploys GitHub Pages, so the
   live URL serves the new snapshot. No manual step.

## Snapshot date — what the hosted page shows

- `index.html` is a **snapshot**, not a live feed. It carries market data as of
  its build date (the page header shows the as-of date, e.g. Dec 24, 2026 data
  in the first push).
- The browser cannot refresh it live: NSE / EQSIS / Yahoo block cross-origin
  fetches from a hosted or local file (CORS — tested Dec 25, 2026). The page's
  update button reports this plainly instead of failing silently.
- The **Space inside Muse is the always-current version**. The Pages page is
  the shareable, any-device copy of the latest snapshot Muse pushed.

## Sync mechanics (Muse side)

- Local source of truth: `~/workspace/screener-repo/`
  (`index.html`, `README.md`, `.github/workflows/pages.yml`,
  `docs/UPDATE_SYNC.md`, `scripts/check_sync.sh`).
- Pushes use the GitHub connector's snapshot procedure
  (`github push-files`, UTF-8 files, ≤16 MiB total — `index.html` is ~3 MB).
- A sync record (`~/workspace/screener-repo.muse-github-snapshot-sync.json`,
  kept outside the repo, never pushed) tracks the last confirmed commit SHA
  and pushed paths, so divergence is detected instead of overwritten blindly.
- After each push, Muse reads `README.md` back from GitHub to verify, and
  reports the commit SHA. A push is never claimed without that read-back.
- `scripts/check_sync.sh` compares the sha256 of the local `index.html`
  against the copy in this repo folder and, when run inside a clone, against
  `origin/main`.

## One-time owner step

GitHub Pages must be enabled once by the repo owner:
**Settings → Pages → Build and deployment → Source: GitHub Actions.**
After that, every push to `main` deploys automatically to
`https://bhupesh-debug.github.io/Screener/`.

## Boundaries

- Paper/educational only — no advice, no broker execution, no order placement.
- Data-source limits are labelled in the page (partial EQSIS/sector tables,
  partial earnings-date coverage). Nothing is filled in or fabricated.
- Sync metadata (local paths, other repos' targets) is never pushed.
