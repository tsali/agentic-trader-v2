# Trades

Every filled V2 and V3 buy and sell, generated from the desk's decision log (no-op runs and dry runs are left out). Deposits are listed separately and are never counted as profit. Blank cells mean the log did not record that field.

- Filled trades: **22** (15 buys, 7 sells)
- Closed round trips with a recorded result: **7**, winners **0**, realized total **-$29.62**
- SGOV buys are cash parked in a T-bill ETF, not a market bet.

| Date | Rulebook | Ticker | Side | Qty | Price | Amount | Sleeve | Reason | Outcome |
|------|----------|--------|------|-----|-------|--------|--------|--------|---------|
| 2026-10-26 | V2 | META | SELL | 0.008592 | 633.15 | $5.44 | sat | OPEN legacy adoption exit: legacy V1 breakout failed, below 50d 663.8 | realized -$0.99 (-15.4%) |
| 2026-10-26 | V2 | XLE | BUY | 1.300579 | 69.20 | $90.00 | core | XLE strongest 3mo trend +16.0% (vs XLV +10.9%), only candidates above rising 50d were XLE/XLV | sold, see sell row |
| 2026-11-04 | V2 | XLE | SELL | 1.300579 | 62.79 | $81.66 | core | MIDDAY STOP exit core XLE: energy trend leader (broken) | realized -$8.34 (-9.27%) |
| 2026-11-05 | V2 | XLV | BUY | 0.443864 | 191.50 | $85.00 | core | healthcare is the 3mo trend leader above rising 50d, defensive leadership while tech breaks down | sold, see sell row |
| 2026-11-19 | V2 | XLY | BUY | 0.52103 | 119.00 | $62.00 | core | only XLV and XLY are above a rising 50d of the 12 core candidates (blended 3/6/12mo score XLV +13.2%, XLY +0.2%), so the basket is XLV+XLY | sold, see sell row |
| 2026-11-19 | V2 | XLV | SELL | 0.443864 | 177.26 | $78.68 | core | CLOSE SELL core XLV STOP: healthcare leadership faded, price hit V2.1 -7% hard cap | realized -$6.32 (-7.4%) |
| 2026-11-20 | V2 | XLY | SELL | 0.52103 | 116.06 | $60.47 | core | OPEN SELL core XLY REGIME exit: regime moved to RISK-OFF, rule exits core | realized -$1.53 (-2.5%) |
| 2026-12-04 | V3 | QQQ | BUY | 0.500483 | 659.36 | $330.00 | base | AGGRESSIVE base 30% in QQQ, long-term anchor (capped at $330 by 25% order cap, ~$70 top-up at MIDDAY) | open |
| 2026-12-04 | V3 | XLV | BUY | 1.509637 | 185.48 | $280.01 | tactical | top dual-momentum score 17.6 vs SGOV 2.2, above rising 50d 178.8, +0.7% vs 20d | sold, see sell row |
| 2026-12-04 | V3 | XLF | BUY | 3.272631 | 56.84 | $186.02 | tactical | score 5.1 > SGOV 2.2, above rising 50d 56.0, -0.4% vs 20d (XLE #2 score but below falling 50d, ineligible) | sold, see sell row |
| 2026-12-04 | V3 | QQQ | BUY | 0.106523 | 657.14 | $70.00 | base | AGGRESSIVE base 30% in QQQ, completes migration target (~$399 of $1332) | open |
| 2026-12-04 | V3 | SGOV | BUY | 2 | 100.46 | $200.92 | cash | satellite sleeve (35%) unfilled: screen of DY/AEIS/FN/ACLS/MOD/KLIC/FORM/AOSL found none with rising 20d+50d and >1M avg vol, and QQQ -2.2% today | open |
| 2026-12-07 | V3 | SGOV | BUY | 0.517535 | 100.48 | $52.00 | cash | leftover cash from 12/4 build -> T-bills, keep ~$13.60 buffer | open |
| 2026-12-09 | V3 | XLF | SELL | 3.272631 | 55.84 | $182.75 | tactical | CLOSE SELL tactical #2 trend break: XLF 55.84 below 50d ~56.10 at 15:30 ET (rule: close below 50d) | realized -$3.27 (-1.76%) |
| 2026-12-10 | V3 | SGOV | BUY | 1.810829 | 100.51 | $182.00 | cash | settled XLF proceeds -> T-bills | open |
| 2026-12-10 | V3 | XLV | SELL | 1.509637 | 179.60 | $271.13 | tactical | CLOSE SELL tactical #1 trend break: XLV 179.60 below 50d ~179.93 at 15:30 ET (rule: close below 50d) | realized -$8.88 (-3.2%) |
| 2026-12-11 | V3 | SGOV | BUY | 2.705121 | 100.55 | $272.00 | cash | settled XLV proceeds -> T-bills | open |
| 2026-12-15 | V3 | QQQ | BUY | 0.05652 | 636.94 | $36.00 | base | AGGRESSIVE base 30% in QQQ (~$423 of $1409), long-term anchor | open |
| 2026-12-15 | V3 | SGOV | BUY | 0.62646 | 100.56 | $63.00 | cash | no tactical ETF eligible on 12/14 closes (all below 50d or 50d falling | open |
| 2026-12-23 | V3 | SGOV | SELL | 2 | 100.31 | $200.63 | cash | MIDDAY SELL 2 SGOV (limit 100.31, filled 100.315, $200.63, settles 12/24), FIFO from row 1423 @100.46: free cash for a possible 1-share AVAV... | realized -$0.29 (-0.14%) |
| 2026-12-24 | V3 | AVAV | BUY | 1 | 135.64 | $135.64 | sat | 12/8 earnings beat (EPS 0.89 vs 0.43 est) + raised FY27 outlook + $2B backlog | open |
| 2026-12-24 | V3 | SGOV | BUY | 0.823977 | 100.37 | $82.70 | cash | cash parking | open |

## Deposits

Total contributed: **$1,450.00**. Each deposit buys fund-style units at that day's NAV, so new money never shows up as a gain.

| Date | Amount | Note |
|------|--------|------|
| 2026-08-07 | $50.00 | V1 seed |
| 2026-10-24 | $100.00 | The operator top-up before V2 start |
| 2026-11-19 | $100.00 | auto-deposit (first of re-setup schedule) |
| 2026-12-01 | $100.00 | auto-deposit 12/1 (pending_deposits 100, credited to buying power) |
| 2026-12-04 | $1,000.00 | The operator lump sum (pending_deposits 1000, credited to buying power 12/4) |
| 2026-12-15 | $100.00 | auto-deposit 12/15 (pending_deposits 100, credited to buying power) |
