# Agentic Trader: The Trading Desk (V3)

An AI agent trading a small, real Robinhood brokerage account, with every rule, trade and weekly result kept in public. This repo started as V2 of the [$50 Agentic Trader](https://github.com/tsali/50-dollar-agentic-trader) and now runs the V3 rulebook.

**Want to run one yourself?** Read **[INSTALL.md](INSTALL.md)**, a step-by-step guide written for someone who has never used a terminal. Start in paper mode.

## The short history

- **V1 (Aug to Oct 2026).** A $50 experiment. 164 trades, no blow-ups, every rule honored, and a flat result: **+1.42%** while QQQ gained about 5%. It traded on social-media hype, checked every 10 minutes and kept 30% in cash by rule. The [V1 post-mortem](https://github.com/tsali/50-dollar-agentic-trader/blob/main/POSTMORTEM.md) has the details.
- **V2 and V2.1 (Oct 24 to Dec 3, 2026).** A "trading desk" that put most of the money in one trending ETF plus a few swing trades. It made 7 trades (4 round trips) and every round trip lost money, mostly from buying one hot sector (energy, then healthcare) near its peak. Then a risk-off rule left it 100% in idle cash for two weeks.
- **V3 (live since Dec 4, 2026).** Built to fix those two mistakes: an always-invested base, a diversified tactical sleeve that only buys what is trending, and idle cash parked in Treasury bills instead of sitting at zero.

## How V3 thinks

The agent runs three times every weekday (just after the open, at midday and near the close), plus a review after Friday's close. Each run it reads the account, checks its rules, and either trades or writes down why it did nothing.

**Three sleeves.** The account is split into three parts, each with its own job:

- **Base** (always invested). The long-term anchor. New deposits go here first. It has no stop-loss and aims to hold over a year. It only shrinks in a confirmed bear market: SPY closing more than 3% below its 200-day average on 10 sessions in a row cuts it in half, and 2 closes back above the 200-day restore it.
- **Tactical** (trend following across ETFs). The candidates are QQQ, SPY, SMH, XLK, XLF, XLI, XLV, XLE, XLY, XLC, IWM and GLD. Each gets a score: the average of its 3, 6 and 12 month returns. A fund is eligible only if its score beats Treasury bills and its price is above a rising 50-day average. It won't buy a fund more than 6% above its 20-day average (no chasing). Rebalanced at the start of each month and after each deposit. Between rebalances a holding leaves on an 8% loss from entry or a close below its 50-day average.
- **Satellite** (single-stock swing trades). Only when there is a real, checked catalyst (an earnings beat with raised guidance, an analyst upgrade, a business event, or a breakout on heavy volume) plus price strength against its sector and QQQ. Entries are timed near the day's average price (VWAP), never on a morning spike. Each trade is sized so that hitting its stop costs a small, fixed slice of the account. This sleeve is off below $1,000.

**Aggressive profile.** This account runs the aggressive settings. At $1,000 and up: base 30% (held in QQQ), tactical 35% (the top 2 funds, weighted 60/40 toward the leader), satellites 35% (at most 3 positions, each capped at 15% of the account). Below $1,000: base 40%, tactical 60%, no satellites.

**Leveraged slice.** Up to 10% of the account may sit in one leveraged ETF (TQQQ, QLD, UPRO, SSO or SOXL), taken out of the tactical share, but only when the market is fully risk-on: SPY above its 200-day average and QQQ above a rising 50-day average, both on official closes. It exits at once if QQQ closes below its 50-day, on a 15% loss, or if risk-on ends. It never adds to a loser. This is the only place leverage is allowed.

**SGOV parking.** Any money a sleeve can't use (nothing eligible, sleeve switched off, proceeds waiting for the next rebalance) goes into SGOV, a short-term Treasury bill ETF, instead of sitting as idle cash. About 1% stays in cash for rounding.

**New-buy entry buffer (added Dec 11).** A tactical fund must close at least 2% above its 50-day average before a *new* buy. XLF was bought only about 0.6% above that line, and one small dip forced it out a few days later. Funds already held keep the old rule, so exits are unchanged.

**Honest scorekeeping.**

- **Deposits are never profit.** The account gets $100 on the 1st and 15th of each month, plus occasional lump sums. Each deposit buys "units" at the current value per unit, like a mutual fund. Performance is the change in that value per unit (NAV), so new money can't make the desk look smarter than it is.
- **Shadow SPY benchmark.** A pretend account that started with the desk's value on Dec 4 and puts every later deposit straight into SPY. The real question each week is "did the desk beat just buying SPY?"
- QQQ's change since V2 started is reported too.

**Safety rules that never switch off.**

- **Drawdown breaker:** if NAV falls below 75% of its peak, the agent sells everything except SGOV, writes HALT to its MODE file and stops until a human restarts it. Deposits can't trip it.
- **Daily loss limit:** if the account is down more than 6% on the day (not counting deposits), no new buys until tomorrow. Exits still run.
- **Hard floor:** at $35 or less, the bot halts.
- No margin, options, short selling or crypto. Only settled cash is spent. After selling at a loss it won't rebuy the same ticker for 31 days (wash-sale rule). No single order over 25% of the account. If any market data looks wrong, it does nothing that run.
- **No values filter.** The bot can buy anything US-listed. That is deliberate: the operator's personal views are kept out of the experiment.

The full rulebook the agent runs on is **[STRATEGY.md](STRATEGY.md)**, with the account number and personal details redacted. The runner script is [trader_v2.sh](trader_v2.sh).

## Status

<!-- STATUS:START -->
| | |
|---|---|
| As of | 2026-12-25 16:05 ET (last desk run that wrote the snapshot) |
| Rulebook | V3 (2026-12-04), aggressive profile |
| Total value | $1,437.66 |
| Contributed | $1,450.00 (deposits, never counted as profit) |
| Value vs contributed | -$12.34 (-0.85%) |
| NAV per unit | 0.9004 (started at 1.0000 on 2026-10-24), time-weighted return -9.96% |
| Shadow SPY | $1,451.42: the desk's value on 2026-12-04 plus every later deposit, all bought into SPY. Desk is $13.76 behind |
| QQQ since V2 start | -3.50% (from 704.39 on 2026-10-23) |
| Drawdown check | NAV is 99.9% of its peak (breaker trips below 75%) |
| Holdings | QQQ $451.03 (base), SGOV $851.53 (cash), AVAV $135.10 (sat), cash $0.00 |
| Mode | LIVE, real money |
<!-- STATUS:END -->

The table above is refreshed automatically every Saturday morning by a script (no AI involved) that reads the desk's own snapshot and state files. The week-by-week numbers are in **[WEEKLY.md](WEEKLY.md)**, every filled trade in **[TRADES.md](TRADES.md)**, and every rule change in **[CHANGELOG.md](CHANGELOG.md)**.

## Honest caveats

The numbers are small and the time span is short. NAV is down since V2 started because V2's losing trades happened while the account was small, before the $1,000 deposit. Since V3 started, the desk is ahead of the shadow SPY benchmark mostly because about 70% of it sat in Treasury bills while the market fell; that is a defensive rule working, not stock-picking skill. One good month is noise. Beating "just buy SPY" over 6 to 12 months is the real bar, and if V3 fails it, this repo will say so.

This is an experiment, not financial advice. Not affiliated with or endorsed by Robinhood or any company mentioned.
