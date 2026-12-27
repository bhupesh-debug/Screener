# Top 1% Screener — Nifty 500

A single-file, zero-dependency HTML screener for the Nifty 500, built and kept in sync by Muse. This repository hosts the live page via **GitHub Pages**: every time the screener is updated in Muse, the new `index.html` is pushed here and Pages redeploys automatically.

> **Paper / educational only.** This is an analysis tool, not investment advice. No broker execution, no order placement, no return promises.

## What's inside

- **Screener (Nifty 500)** — ★ accumulation (CMP, volume and delivery quantity each above their previous-5-session averages, delivery from NSE Full BhavCopy), Darvas box, CPR/NCPR, volume/delivery multiples, 200DMA, F&O PCR, score, Top 5, BUY / SELL / IGNORE zones, ⚠ extreme-print flag (>5× volume + <10% delivery), ★ persistence, earnings flag, fundamentals filters, analyst targets.
- **Bhavcopy Date Changer** — recent refreshed sessions with per-day ★ and crossing counts.
- **Chart Patterns** — deterministic swing-pivot detection (not AI/ML); backtest is weak, use as watchlist/confluence only.
- **F&O** — PCR, OI support/resistance, ATM premium, max pain, paper structure; filtered names can be sent to the research prompt box.
- **EQSIS Option Chain** — imported table, labelled partial.
- **Screener.in Sectors** — sector compare tables (top ~25 per sector, honestly partial).
- **MF NAV (AMFI)** — 14,561 schemes, 56 AMCs, 104 categories.
- **Indices GTT Watchlist** — GTT price = 25-day low × 1.05, distance-to-GTT filter. Watchlist label only, no orders.
- **ROCE 40 Screen** — ROCE > 40 + volume + dividend-yield screen.
- **Research prompts** — 21 saved prompts + prompt box.

Every tab has filters (search, numeric ranges, dropdowns, clear-all, result counts).

## Architecture

```mermaid
flowchart LR
    subgraph SRC["Data sources"]
        NSE["NSE BhavCopy<br/>(equity + F&O + indices)"]
        AMFI["AMFI NAVAll.txt<br/>(mutual fund NAVs)"]
        SCR["screener.in<br/>(sectors, ROCE screen)"]
        EQSIS["eqsis.com<br/>(option chain, partial)"]
        YF["yfinance<br/>(fundamentals, targets)"]
    end

    subgraph MUSE["Muse (build + sync)"]
        BUILD["Screener build<br/>scoring, ★, zones, filters"]
        SPACE["Top 1% Screener Space<br/>always-current, auto-refresh<br/>weekday evenings IST"]
        HTML["Top1_Screener.html<br/>single-file snapshot"]
    end

    subgraph GH["GitHub"]
        REPO["bhupesh-debug/Screener<br/>index.html + docs + workflow"]
        ACTIONS["GitHub Actions<br/>.github/workflows/pages.yml"]
        PAGES["GitHub Pages<br/>live hosted HTML"]
    end

    NSE --> BUILD
    AMFI --> BUILD
    SCR --> BUILD
    EQSIS --> BUILD
    YF --> BUILD
    BUILD --> SPACE
    BUILD --> HTML
    HTML -->|"push on every update<br/>(snapshot sync)"| REPO
    REPO -->|"push to main"| ACTIONS
    ACTIONS --> PAGES
    PAGES --> USER["Browser<br/>(any device, no install)"]
    SPACE --> USER
```

## Update flow

```mermaid
sequenceDiagram
    actor U as Bhupesh
    participant C as Muse chat
    participant S as Screener Space
    participant H as Top1_Screener.html
    participant G as GitHub repo (Screener)
    participant P as GitHub Pages

    U->>C: "Screener update karo / filter add karo"
    C->>S: Apply change, refresh data
    C->>H: Rebuild single-file HTML snapshot
    C->>G: Push index.html (+ docs if changed)
    G->>P: Actions workflow deploys Pages
    P-->>U: Live page updated (same URL)
    Note over S,P: Space is always-current;<br/>Pages serves the latest pushed snapshot
```

## Snapshot vs Space — read this

- The **Space** inside Muse refreshes automatically on weekday evenings IST after NSE close. It is the always-current version.
- The **HTML in this repo** is a snapshot: it carries the data as of its build date (shown in the page header). It does not fetch live data in the browser — one-touch live update from a local/hosted file is CORS-blocked by the data sources (tested).
- Every screener update made in Muse is synced here by pushing a fresh `index.html`, so the Pages URL always shows the latest snapshot Muse produced. See [`docs/UPDATE_SYNC.md`](docs/UPDATE_SYNC.md).

## Enabling GitHub Pages (one-time, repo owner)

1. Open the repo on GitHub → **Settings → Pages**.
2. Under **Build and deployment → Source**, choose **GitHub Actions**.
3. Push to `main` (or re-run the workflow) — the page deploys to `https://bhupesh-debug.github.io/Screener/`.

## Repository layout

| Path | Purpose |
|---|---|
| `index.html` | The screener itself — single file, zero dependencies |
| `.github/workflows/pages.yml` | Deploys `index.html` to GitHub Pages on every push to `main` |
| `docs/UPDATE_SYNC.md` | How Muse syncs updates here, and the snapshot rules |
| `scripts/check_sync.sh` | Compares local HTML sha256 against the repo copy |

## Honest limits

- Earnings-date coverage is partial (~51%) — no flag does not mean no results.
- Sector tables list the top ~25 companies per sector (source limit), labelled partial.
- EQSIS option-chain table is partial.
- Chart-pattern backtest is weak; patterns are a watchlist aid, not a signal.
- Paper/educational only. Not advice.

## Research
See [docs/research/](docs/research/README.md) — star-filter, confluence, Top-5 stress, Indices GTT distance, delivery-gate tests.
