# How to run your own copy (beginner guide)

This guide assumes you have never used a terminal. Go slowly, copy each command exactly, and read what each step does before you run it.

> **Read this first.** This bot trades real money when it is switched to LIVE. You can lose money, including all of it. Nothing here is financial advice. Start in paper mode (DRY_RUN), stay there for at least two weeks, and only ever give it money you can afford to lose.

## 1. What you need

- **A computer that stays on during market hours.** A Linux PC, a Raspberry Pi, or a cheap cloud server (a "VPS") all work. The commands below are for Debian, Ubuntu or Raspberry Pi OS. A Mac works with small changes; Windows is easiest through WSL (Windows Subsystem for Linux).
- **A Robinhood account.** This bot is Robinhood-specific. It talks to the broker only through Robinhood's own tool server (see below). Use a separate, small account just for the bot, so its record stays clean and a mistake can't touch your other money.
- **Claude Code**, Anthropic's command-line version of Claude, logged in with a paid Claude subscription or an Anthropic API key. Every bot run uses Claude, so it costs usage. A run can take up to 10 minutes and 60 steps, and there are 16 runs a week.
- **The Robinhood MCP server.** "MCP" is the standard way an AI tool connects to an outside service. The live desk connects Claude Code to Robinhood's server at `https://agent.robinhood.com/mcp/trading`, registered under the name `robinhood-trading`. Robinhood decides who can use it and how you sign in, so check their site if the sign-in step below doesn't work for you.

How the pieces fit: on a schedule, the computer runs `trader_v2.sh`. That script reads the MODE file, then starts Claude Code in "headless" mode (`claude -p`) with the rulebook as its instructions. It hands Claude an explicit list of allowed tools (`--allowedTools`): read-only Robinhood tools (portfolio, positions, quotes, indicators, price history, earnings, analyst ratings), web search, and a general shell (Bash) for keeping its records. That shell can run any command your user can, so run the bot under a normal user account, never as root. **The two order tools (`review_equity_order` and `place_equity_order`) are only added when MODE is LIVE and the session is not the Friday review.** In DRY_RUN the bot physically cannot place an order. It writes down what it would have done.

## 2. Install

### 2.1 Open a terminal

On Ubuntu or Raspberry Pi OS, press Ctrl+Alt+T, or find "Terminal" in the app menu. On a cloud server you connect with `ssh` from your own computer (your provider shows you how). A terminal is a window where you type a command and press Enter. When a command below starts with `sudo`, it may ask for your computer password; typing it shows nothing on screen, which is normal.

### 2.2 Install the basic tools

```bash
sudo apt update
sudo apt install -y git python3 sqlite3 curl nano
```

This installs git (downloads this project), python3 and sqlite3 (the bot keeps its trade log in a small SQLite database), curl (downloads files) and nano (a simple text editor).

### 2.3 Install Claude Code and log in

```bash
curl -fsSL https://claude.ai/install.sh | bash
```

Then close the terminal, open a new one, and type:

```bash
claude
```

Follow the login prompts (it opens a browser link). When you see Claude's prompt, type `/exit` to leave. If anything here fails, use the official setup page: https://docs.claude.com/en/docs/claude-code/setup

### 2.4 Connect Claude Code to Robinhood

```bash
claude mcp add --transport http --scope user robinhood-trading https://agent.robinhood.com/mcp/trading
```

Then start `claude` again, type `/mcp`, pick `robinhood-trading`, and finish the sign-in in your browser. Type `/exit` when it shows as connected.

The name must be exactly `robinhood-trading`. The runner allows tools by names like `mcp__robinhood-trading__get_portfolio`, so a different name means the bot sees no broker tools at all.

### 2.5 Download the bot

```bash
git clone https://github.com/tsali/agentic-trader-v2.git ~/agentic-trader
cd ~/agentic-trader
```

`~` means your home folder, so the bot lives in `~/agentic-trader`. Every later step assumes you are in that folder (run `cd ~/agentic-trader` if you open a new terminal).

### 2.6 Make your private rulebook

The runner reads a file called `TRADER_PROMPT_V3.md`. Make it from the public STRATEGY.md:

```bash
cp STRATEGY.md TRADER_PROMPT_V3.md
nano TRADER_PROMPT_V3.md
```

In the editor, change these things (move with the arrow keys; save with Ctrl+O then Enter; quit with Ctrl+X):

1. **`<ACCOUNT_NUMBER>`** on the first line: put your bot account's number here so the agent only ever touches that account. This file is now private. **Never upload it or paste it anywhere public.**
2. **The nickname** `DjRaptorG` and the name `Amy` on the first line: change them to your account's nickname and whatever you want to call your bot.
3. **Section 9, TELEGRAM:** it points at a notification script that is not included. If you don't have your own, replace that whole section with: `9. NOTIFICATIONS: none. Do not send Telegram messages; put everything in the log.`
4. **Deposits:** the rulebook says $100 arrives on the 1st and 15th. If yours differs, edit that sentence. The bot still detects any deposit on its own.

### 2.7 Finish the setup

```bash
sed -i '/reddit_pull.py/d' trader_v2.sh
sqlite3 signals.db "CREATE TABLE IF NOT EXISTS decisions(id INTEGER PRIMARY KEY, ts TEXT, ticker TEXT, proposed TEXT, action TEXT, qty REAL, price REAL, status TEXT, rationale TEXT, outcome TEXT);"
echo DRY_RUN > MODE
chmod +x trader_v2.sh
printf '%s\n' TRADER_PROMPT_V3.md .env signals.db v2_state.json agentic_snapshot.json MODE >> .git/info/exclude
```

Line by line:

1. Removes the Reddit-scraper line. That helper script is not part of this repo.
2. Creates the trade log (the `decisions` table) the rulebook writes to. The rulebook also mentions optional `reddit_mentions` and `ideas` tables; without them the bot just skips those inputs.
3. **Sets paper mode.** DRY_RUN means no real orders, ever.
4. Makes the runner executable.
5. Tells git to never track your private files, so you can't publish them by accident.

The bot creates `v2_state.json` (its memory) and `agentic_snapshot.json` (a one-screen summary) on its first run.

### 2.8 Try one run by hand

```bash
./trader_v2.sh OPEN
tail -n 40 ~/logs/trader-v2.log
```

The first command runs one "market open" session (it can take a few minutes). The second shows the last 40 lines of the log. You should see a line like `===== V2 OPEN run ... MODE=DRY_RUN =====`, then the bot's plain-English summary, then `===== V2 OPEN done ... =====`. The log says "V2" because the runner kept its old name; it runs whatever rulebook is in `TRADER_PROMPT_V3.md`.

### 2.9 Schedule it with cron

**cron** is the built-in Linux scheduler. You give it lines that say "at this minute and hour, on these days, run this command." Each line has five time fields: minute, hour, day of month, month, day of week (1 = Monday, 5 = Friday; `*` means "any").

The times below are **US Eastern** (market time). Check your computer's time zone with `timedatectl`. If it isn't `America/New_York`, the easiest fix on a computer dedicated to this is:

```bash
sudo timedatectl set-timezone America/New_York
```

Find your username and where Claude Code was installed:

```bash
whoami
which claude
```

Open your schedule with `crontab -e` (pick nano if asked) and add these lines at the bottom. Replace `YOURNAME` with the output of `whoami`, and make sure the folder from `which claude` (without the `/claude` at the end) is in the PATH line:

```
PATH=/home/YOURNAME/.local/bin:/usr/local/bin:/usr/bin:/bin
45 9 * * 1-5 $HOME/agentic-trader/trader_v2.sh OPEN
30 12 * * 1-5 $HOME/agentic-trader/trader_v2.sh MIDDAY
30 15 * * 1-5 $HOME/agentic-trader/trader_v2.sh CLOSE
5 16 * * 5 $HOME/agentic-trader/trader_v2.sh WEEKLY
```

- `PATH=...` tells cron where to find programs. cron starts with a very short list, and without this it can't find `claude`.
- `45 9 * * 1-5 ... OPEN`: 9:45 AM, Monday to Friday. The open session, 15 minutes after the market opens (the rulebook bans orders in the first 15 minutes).
- `30 12 * * 1-5 ... MIDDAY`: 12:30 PM weekdays. Checks exits and stops, and may look for new entries.
- `30 15 * * 1-5 ... CLOSE`: 3:30 PM weekdays, before the 4:00 PM close. Exits only, no new buys.
- `5 16 * * 5 ... WEEKLY`: 4:05 PM Fridays, after the close. A review of the week. It never trades.

Save and exit. `crontab -l` shows what is scheduled.

### 2.10 Paper trade for at least two weeks

Leave MODE on DRY_RUN for **at least two weeks** of market days. Read the log every day. Ask yourself: do its reasons make sense? Does it follow its own rules? Would you be OK if those trades had been real?

### 2.11 Going live (only when you're ready)

Put a small amount in the bot's account first. Then:

```bash
echo LIVE > ~/agentic-trader/MODE
```

From the next scheduled run, it places real orders within its rules.

## 3. Checking that it works

- **The log:** `tail -n 60 ~/logs/trader-v2.log` shows the latest runs. Every run starts with `===== V2 <SESSION> run` and ends with `===== V2 <SESSION> done`.
- **The trade log:** see the last 10 decisions with
  `sqlite3 ~/agentic-trader/signals.db "SELECT ts, ticker, action, status, substr(rationale,1,120) FROM decisions ORDER BY id DESC LIMIT 10;"`
  Every run writes a row, even when it does nothing.
- **The summary:** `cat ~/agentic-trader/agentic_snapshot.json` shows total value, cash, positions and the shadow-SPY benchmark value.
- **Notifications (optional):** the live desk sends Telegram messages on every trade and a weekly review. That needs your own sender script and bot token, and it is not required. Without it, everything still goes to the log.

## 4. Safety, in plain words

- **Real money can be lost.** The rules limit losses; they can't prevent them. This desk's V2 strategy lost money on every trade it closed.
- **Start tiny.** Use an amount you would be fine losing completely.
- **The kill switch:** `echo HALT > ~/agentic-trader/MODE`. Every run after that does nothing until you set it back. To stop it for good, also delete the cron lines with `crontab -e`. HALT does not sell what it already holds; do that yourself in the Robinhood app if you want out.
- **This is not financial advice.** It is a public experiment.
- **Never share API keys, tokens or passwords.** Don't paste them into the rulebook, a chat, an issue or a screenshot. If one leaks, revoke it right away.
- **Never put your account number in public files.** Keep it only in your private `TRADER_PROMPT_V3.md`, and never push that file anywhere.

## 5. Troubleshooting

**The log says `claude: command not found`.**
cron can't find Claude Code. Run `which claude` and make sure that folder is in the `PATH=` line at the top of `crontab -e`.

**Nothing at all shows up in the log.**
Check `crontab -l` for your lines, check the time zone with `timedatectl`, and make sure the runner is executable (`chmod +x ~/agentic-trader/trader_v2.sh`). Running `~/agentic-trader/trader_v2.sh OPEN` by hand should always add to the log.

**The bot says it can't reach Robinhood, or has no portfolio tools.**
The broker connection isn't signed in, or it has the wrong name. Run `claude mcp list`: you should see `robinhood-trading`. If it needs sign-in, open `claude`, type `/mcp` and log in again.

**The log mentions `reddit_pull.py`.**
You skipped the `sed` line in step 2.7. Run it again from inside `~/agentic-trader`.

**It never buys anything.**
In DRY_RUN it never places orders; it only logs what it would do. In LIVE, sitting in SGOV (Treasury bills) is often the correct answer under these rules, for example when nothing is trending up. The reason is always written in the log and in the `decisions` table.

**It stopped and MODE says HALT, but I didn't do that.**
A safety rule fired: the drawdown breaker or the hard floor. Read the log to see why before you set it back to DRY_RUN or LIVE.

**It mentions Telegram errors.**
Replace section 9 of your private `TRADER_PROMPT_V3.md` as described in step 2.6.

**My Claude usage runs out.**
16 runs a week adds up. Each run is capped at 10 minutes and 60 steps by the runner (`timeout 600` and `--max-turns 60`).
