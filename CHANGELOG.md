# Changelog

## 2026-12-11: V3 tweaks from the first weekly review
- New-buy entry buffer: a tactical fund must close at least 2% above its 50-day average before a new buy. XLF had been bought about 0.6% above it and one dip forced it out. Funds already held are unaffected and the exit rules are unchanged.
- The Friday WEEKLY review on a LIVE account is no longer labeled [DRY-RUN]. It still never places orders, but the account and the week's trades are real, so the label was wrong.

## 2026-12-04: V3 goes live
- Replaced the V2 "core plus satellites" desk with three sleeves: an always-invested BASE, a dual-momentum TACTICAL ETF sleeve (score = average of 3/6/12 month returns, must beat T-bills and sit above a rising 50-day), and a catalyst SATELLITE sleeve (off below $1,000).
- Idle and risk-off money now goes to SGOV (a Treasury bill ETF) instead of sitting as cash.
- Aggressive profile: at $1,000 and up, base 30% in QQQ, tactical 35% (top 2, weighted 60/40), satellites 35% (max 3). Optional leveraged slice up to 10% only in full risk-on, with a 15% stop.
- New benchmark: shadow SPY, which buys SPY with the desk's starting value and every later deposit. QQQ is still reported.
- Safety: drawdown breaker at 75% of peak NAV (time-weighted, so deposits can't trip it), daily loss limit 6%, hard floor, settled-cash-only buying, 31-day wash-sale guard, no order over 25% of the account, approval gate for orders over $2,500 once the account passes $25,000.
- $1,000 lump-sum deposit on 2026-12-04 (contributed total now $1,350). On its first day V3 bought QQQ (base), XLV and XLF (tactical) and parked the rest in SGOV.
- Why: V2 made 7 trades (4 round trips) and every round trip lost, mostly from buying one hot sector near its peak, then sat 100% in idle cash for two weeks.

## 2026-12-01: Deposit
- $100 scheduled deposit landed and was booked as new units, not profit.

## 2026-11-19: V2.1
- Core became a basket of the top 2 or 3 trending ETFs (blended 3/6/12 month ranking) instead of one, with a no-chase rule (no buys more than 6% above the 20-day), monthly rebalance and a 7% hard cap on core losses.
- Regime changes judged on official daily closes with hysteresis, so SPY hugging its 200-day doesn't cause whipsaw.
- $100 deposits on the 1st and 15th set up again (the November ones never landed); first one 2026-11-19.

## 2026-10-24: V2 created
- Rebuilt the agent as a "trading desk": regime filter, core ETF plus catalyst swing trades, thesis and trend exits, ATR trailing stops, 2% risk sizing, three decision sessions a day, Friday desk review.
- Removed V1's forced 30% cash rule, fixed +12%/-10% exits, 10-minute cadence, and Reddit-hype entry trigger.
- Kept: -15% drawdown breaker, hard floor, kill switch, no leverage/options/shorts, data fail-safe, no values filter.
- Starting capital $149.71 (V1 ending balance $49.71 + $100 deposit). Benchmark QQQ 704.39.
- Funding: $100 auto-deposits on the 1st and 15th. Return is tracked time-weighted (NAV per unit) so new money isn't mistaken for performance.
- First regime read (2026-10-24, dry run): NEUTRAL (SPY above its 200-day; QQQ below a falling 50-day).
