#!/bin/bash
# Trading desk runner (rulebook V3 since 2026-12-04: TRADER_PROMPT_V3.md). Usage: trader_v2.sh OPEN|MIDDAY|CLOSE|WEEKLY
# MODE file: LIVE = real orders, DRY_RUN (or anything else) = no orders, HALT = do nothing.
SESSION="${1:-OPEN}"
cd "$(dirname "$0")" || exit 1
set -a; . ./.env 2>/dev/null; set +a
LOG=$HOME/logs/trader-v2.log
mkdir -p $HOME/logs
MODE=$(tr -d '[:space:]' < MODE 2>/dev/null)
if [ "$MODE" = "HALT" ]; then
  echo "== V2 $SESSION skipped: MODE=HALT $(date '+%F %T %Z') ==" >> "$LOG"; exit 0
fi
echo "===== V2 $SESSION run $(date '+%F %T %Z') MODE=$MODE =====" >> "$LOG"
[ "$SESSION" = "OPEN" ] && timeout 90 python3 reddit_pull.py >> "$LOG" 2>&1

RO="Bash WebSearch WebFetch"
for t in get_portfolio get_accounts get_equity_positions get_equity_quotes get_equity_fundamentals \
         get_equity_technical_indicators get_equity_historicals get_index_quotes \
         get_earnings_results get_earnings_calendar get_equity_analyst_ratings get_equity_tradability; do
  RO="$RO mcp__robinhood-trading__$t"
done
if [ "$MODE" = "LIVE" ] && [ "$SESSION" != "WEEKLY" ]; then
  ALLOW="$RO mcp__robinhood-trading__review_equity_order mcp__robinhood-trading__place_equity_order"
  MODELINE="CURRENT MODE: LIVE (real orders permitted within all rules)."
elif [ "$MODE" = "LIVE" ]; then   # WEEKLY on a LIVE account: a review, never orders, but NOT a dry run (the operator 12/11: the [DRY-RUN] tag was wrong)
  ALLOW="$RO"
  MODELINE="CURRENT MODE: LIVE account, WEEKLY REVIEW session (this session never places orders; the account and this week's trades are real, so do NOT tag anything [DRY-RUN])."
else
  ALLOW="$RO"
  MODELINE="CURRENT MODE: DRY_RUN (do NOT place real orders; log intended actions; prefix Telegram with [DRY-RUN])."
fi
timeout 600 claude -p "${MODELINE}"$'\n'"SESSION: ${SESSION}"$'\n\n'"$(cat TRADER_PROMPT_V3.md)" \
  --allowedTools "$ALLOW" --max-turns 60 >> "$LOG" 2>&1
echo "===== V2 $SESSION done $(date '+%F %T %Z') =====" >> "$LOG"
