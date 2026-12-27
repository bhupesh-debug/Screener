# Your new `*` filter, first stress test — Dec 18 was a rebalance day

**Date:** Mon Dec 21, 2026 (afternoon) · **Data:** your dashboard payload, delivery as-of Fri Dec 18, 2026, coverage 496/500 · Paper/analysis only, not advice.

## The finding

Dec 18 starred **143/500** — nearly double Dec 17 (77) and well above the prior 9 sessions (56–122). That spike is not 143 independent accumulation stories. Friday's close was the **BSE Sensex semi-annual rebalance**: Shriram Finance replaced Trent effective today's open (Dec 21), with passive funds realigning in the final 30 minutes on Dec 18; Bajaj Finance, Sun Pharma, Titan and UltraTech gained weight. Sources: Bajaj Broking / CNBC-TV18 via TradingView, Dec 18, 2026 (links in chat note).

Your filter reads that mechanical flow **backwards** on the two headline names:

| Symbol | Dec 18 flow | Price vs prev-5 avg | Volume | Delivery | `*`? |
|---|---|---:|---:|---:|---|
| TRENT | Forced **selling** (exiting Sensex, est. ~$329m outflow) | **+0.06%** | 13.52x | 24.36x | **Yes** |
| SHRIRAMFIN | Forced **buying** (entering Sensex, est. ~$391m inflow) | −0.34% | 8.67x | 12.08x | No |

TRENT is your #2 star by volume/delivery strength — and it's distribution, not accumulation. The price leg (+0.06%) is the tell: enormous delivery with no price progress. Same caution for any extreme ratio that day (TATACAP 13.87x vol / 18.75x delivery, price only +1.6% — block/rebalance-type print until proven otherwise; SUNPHARMA and ULTRACEMCO stars also sit on Sensex weight increases).

## What survives a cleaner cut

143 stars is a breadth signal, not a shortlist. Applying three mechanical guards — starred on ≥4 of the last 10 sessions (persistence), volume and delivery ratios between 1.5x and 4x (real but not a one-off print), price ≥1% above prev-5 average — leaves **16 names**. Top of that list:

| Symbol | Starred | Price vs prev-5 | Vol | Delivery | Sector |
|---|---:|---:|---:|---:|---|
| SUNPHARMA* | 6/10 | +7.3% | 2.31x | 2.67x | Healthcare |
| ASTERDM | 5/10 | +4.5% | 2.89x | 3.37x | Healthcare |
| COROMANDEL | 5/10 | +2.9% | 2.16x | 3.01x | Chemicals |
| BIOCON | 5/10 | +4.0% | 2.16x | 3.48x | Healthcare |
| POLYMED | 5/10 | +11.1% | 2.05x | 2.60x | Healthcare |
| CPPLUS | 5/10 | +1.2% | 1.64x | 2.09x | Capital Goods |
| FACT | 4/10 | +3.3% | 3.06x | 2.98x | Chemicals |
| AETHER | 4/10 | +4.5% | 2.83x | 3.42x | Chemicals |
| STARHEALTH | 4/10 | +2.5% | 2.54x | 2.54x | Financial Services |
| LUPIN | 4/10 | +7.3% | 2.17x | 2.29x | Healthcare |

\* SUNPHARMA also had a Sensex weight increase on Dec 18 — persistence (6/10) is doing the work there, not Friday alone.
† See dashboard hover values for exact legs.

Sector breadth on Dec 18 also skewed: Consumer Services 12/23 starred (52%), Metals & Mining 10/20 (50%), Healthcare 21/44 (48%) vs Financial Services 28/98 (29%, in line with the 29% universe rate) and Realty 1/14 (7%), Telecom 0/11.

## Proposed fix (your call)

Add two columns/flags to the dashboard, keeping your `*` definition untouched:
1. **Persistence** — starred X of last 10 sessions (data already embedded for the date changer).
2. **Extreme-print flag** — volume or delivery ratio >5x, labelled "check rebalance/block" instead of ranking it as strongest accumulation.

Tonight's scheduled refresh will recompute stars on today's bhavcopy post-close; Dec 18's rebalance prints will also start inflating the prev-5 baselines for TRENT/SHRIRAMFIN-type names for the next five sessions, which is another reason to flag rather than rank them.

*Mechanical model signals only — not investment advice. Nothing traded.*
