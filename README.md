<p align="center">
  <img src="docs/logo.png" width="72" alt="">
</p>

<h1 align="center">Durrty OPTCG Coach</h1>

<p align="center">
  A match tracker and turn-by-turn coach for <b>OPTCGSim</b>, the One Piece Card Game simulator.<br>
  It reads your finished games, tells you where you went wrong, and shows the play that would have been better.
</p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-green" alt="MIT license"></a>
  <img src="https://img.shields.io/badge/platform-Windows%2010%20%7C%2011-blue" alt="Windows 10 | 11">
</p>

<p align="center">
  <img src="docs/screenshots/coach.png" alt="The coach reviewing a game" width="900">
</p>

---

## What it does

- **Tracks every game automatically.** Each match you finish in OPTCGSim shows up a few seconds later, with no copying or importing.
- **Win rates that matter.** Overall, going first vs. second, by opposing leader, and a rolling trend. Above 50% is green, below is red.
- **Coaches each turn.** For every turn you played, it rebuilds the board (your DON!!, your attackers, the opponent's life and the counters actually in their hand) and searches for the best line:
  - **Attacks:** how to split your DON!! so attacks get through or burn the most counters, and whether holding a character back would have won the turn.
  - **Defense:** the cheapest counters that stop each attack, and when you over-countered or wasted counters on a hit you took anyway.
  - **Win conditions:** your deck's finishers, and a "path to win" from the cards in your hand. It flags turns where your win condition was in hand and affordable but you didn't play it.
- **Knows how your deck wants to play.** It reads your list and classifies it as Aggro, Midrange, Ramp or Control (you can override this), then judges turns against that plan, so a ramp play counts as on-plan instead of a mistake.
- **Full card database.** Every card's cost, power, counter, keywords and effects, built from your own sim install and refreshed automatically when the sim updates.
- **Light and dark mode.**

<p align="center">
  <img src="docs/screenshots/overview.png" alt="Overview: win rate, trend and matchups" width="440">
  <img src="docs/screenshots/win-condition.png" alt="A turn where the win condition was missed" width="440">
</p>

## Download

1. Go to the [**Releases**](../../releases) page and download **`Durrty OPTCG Coach.exe`**.
2. Put it anywhere you like, then double-click it. There's nothing to install.

**Running from the source folder instead?** Double-click **`run.bat`** in the main folder. It builds the app the first time (needs the [.NET 8 SDK](https://dotnet.microsoft.com/download), included with Visual Studio 2022) and starts it. After that, `Durrty OPTCG Coach.exe` sits in the main folder and you can start it directly.

**Requirements:** Windows 10 or 11 (64-bit) and OPTCGSim on the same PC. The app uses the Microsoft Edge WebView2 runtime, which comes with Windows 11 and current Windows 10. If it's missing, the app tells you and opens the download page.

> Windows SmartScreen may warn about an app from an unknown publisher the first time. Click **More info → Run anyway**.

## Getting started

1. **Open the app.** It looks for OPTCGSim's `CombatLogs\AutoSaved` folder (inside the sim's `Builds_Windows` folder). If it can't find it, it asks you once, and you can change it later in **Game log → Change folder**.
2. **Pick who you are.** In **Game log**, choose your OPTCGSim name under *You are*. The app remembers it. (With two or more games loaded it usually works this out on its own.)
3. **Play.** Every finished game appears in **Game log** and, if *Add finished games to the tracker automatically* is ticked, in your **Overview** stats.

## Using the app

### Overview
Your record, win rate (overall, going first, going second), current streak and average game length, a rolling win-rate chart and win rate by opposing leader. Filter by your leader, mode or the last 20/50/100 games. You can also log games by hand.

### Game log
Pick a game to see:

| Section | What you get |
| --- | --- |
| **Game plan** | Your deck type and how to play it, both decks' win conditions, and a checklist of milestones (e.g. "Reach 10 DON!! by your 4th turn"). |
| **Coach** | Every turn you played, compared with the best line. |
| **Life chart and turn table** | DON!! used, characters played, attacks, damage and counters, turn by turn. |
| **Play-by-play** | The whole game, readable, colour-coded by player. |
| **Decklists** | Both decks as identified from the log, with cost, power and counter. |
| **End state** | Each player's board, hand and trash when the game ended. |

**Coach verdicts**

| Verdict | Meaning |
| --- | --- |
| ✅ **Best play** | You made the strongest play the numbers allow. |
| 🟠 **Missed pressure** | Nothing could get through, but a different DON!! split would have forced more counters out of their hand. |
| 🔴 **Better line existed** | A different attack would have dealt damage no matter how they countered. |
| 🔴 **Missed lethal** | You had a line that won the game that turn. |
| 🔴 **Win condition missed** | Your finisher was in hand and affordable, but you played something else. |
| 🔴 **Could defend better** | You over-countered, or spent counters on an attack that hit anyway. |

### Settings
- **Theme:** System, Light or Dark (the sun/moon button in the top bar switches instantly).
- **Card database:** shows how many cards are loaded and when the app last checked the sim for updates. **Check for card updates now** forces a rebuild.
- **Card search:** look up any card by name, code, trait or effect. Shortcuts: `x2000` (counter), `p7000` (power), `4c` (cost), `blocker`.
- **Backup and restore:** copy your tracker as JSON or CSV, or merge a backup from another PC.

<p align="center"><img src="docs/screenshots/settings.png" alt="Settings: theme, card database and search" width="900"></p>

## How the coach decides

- It works from the numbers the sim records: DON!!, power, counter values, blockers, life, and the cards in each hand. Card keywords such as **Double Attack**, **Blocker**, **Rush**, **Unblockable** and event counters (only when the defender could pay for them) are taken into account.
- The "best line" assumes the defender knows every attack that's coming and counters as well as possible with the cards they actually held. A line it calls *guaranteed* works against any response.
- It does **not** play out card effects such as On Play abilities, triggers or K.O. effects. Treat its suggestions as a strong second opinion, not gospel.

## Fair play

The coach only reads **finished** games. OPTCGSim saves a match in progress as `*.partial.log`, and the app never opens those, so it can't give advice during a match.

## Your data

Everything stays on your PC. Your tracker, saved games and settings live in `%LOCALAPPDATA%\Durrty OPTCG Coach`. The app doesn't upload anything. Its only network request is for the interface fonts, and it works fine offline.

## Card data and updates

The app doesn't ship any card data. On start-up it builds the card database from **your own OPTCGSim install** (`OPTCGSim_Data`). Every time it opens, and every few minutes while it's open, it checks whether the sim's files have changed. When the sim updates, the database rebuilds automatically and the app tells you how many new cards it found.

## Troubleshooting

**No games show up.** Check that the folder under *Game log* points at `...\Builds_Windows\CombatLogs\AutoSaved`. Only finished games appear.

**"Couldn't find OPTCGSim's game files".** The logs folder must be inside the sim's folder (next to `OPTCGSim_Data`). Use **Change folder** to point at the right install.

**The wrong player is marked as "you".** Change *You are* in **Game log**. Games already in your tracker are corrected automatically.

**It says it needs WebView2.** Install the *Evergreen* WebView2 Runtime from Microsoft, then open the app again.

## Building from source

See [BUILDING.md](BUILDING.md).

## License

[MIT](LICENSE). Use it, fork it, improve it.

## Disclaimer

Durrty OPTCG Coach is a fan-made tool. It isn't affiliated with or endorsed by Bandai, Eiichiro Oda / Shueisha / Toei Animation, or the OPTCGSim developers. *One Piece* and the One Piece Card Game are trademarks of their respective owners. No card images or card data are included in this repository.
