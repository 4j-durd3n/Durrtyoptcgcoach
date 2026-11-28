# Building Durrty OPTCG Coach

## Requirements

- Windows 10/11 (64-bit)
- [Visual Studio 2022](https://visualstudio.microsoft.com/) with the **.NET desktop development** workload, or just the [.NET 8 SDK](https://dotnet.microsoft.com/download)
- OPTCGSim installed (the app reads its logs and builds the card database from it)
- Optional: [Node.js](https://nodejs.org/) 18+ for the card-extraction tool and for formatting

## Build and run

**From the main folder:** double-click **`run.bat`**. It builds `Durrty OPTCG Coach.exe` into the main folder the first time (and again whenever a source file changes), then starts it. After that you can also start the exe directly.

| File | What it does |
| --- | --- |
| `run.bat` | Builds if needed, then starts the app |
| `build.bat` | Always rebuilds `Durrty OPTCG Coach.exe` in the main folder, then starts it (`build.bat nostart` only builds) |

**Visual Studio:** open `DurrtyOPTCGCoach.sln`, switch to **Release** and choose **Build → Build Solution**. The single-file `Durrty OPTCG Coach.exe` is written to the main folder. (**F5** in Debug runs it without publishing.)

The exe is one self-contained file that runs on any 64-bit Windows 10/11 PC with no .NET install.

## Project layout

```
DurrtyOPTCGCoach.sln
run.bat                        build if needed, then start (main entry point)
build.bat                      rebuild Durrty OPTCG Coach.exe into the main folder
src/DurrtyOPTCGCoach/
  Program.cs                   entry point, single-instance guard
  MainForm.cs                  the window; hosts WebView2 and wires it to the sim folder
  LocalApi.cs                  serves the embedded UI and the /api/* endpoints at https://app.local/
  SimFolder.cs                 finds the sim, lists finished logs, locates the game data files
  AppSettings.cs               settings file in %LOCALAPPDATA%\Durrty OPTCG Coach
  Assets/app.ico
  wwwroot/                     the UI (embedded into the exe at build time)
    index.html
    css/app.css
    js/
      util.js                  helpers, storage, theme
      card-extractor.js        builds the card database from the sim's files
      parser.js                OPTCGSim combat-log parser
      coach.js                 deck plans, win conditions, best-play search
      tracker.js               Overview tab: match log, stats, trend chart
      cards.js                 card database loading + update checks, card search
      coach-view.js            the coach panel
      games.js                 Game log tab
      desktop.js               auto-loads finished games from the sim
      data.js                  Settings tab: theme, backup/restore
      app.js                   tabs and start-up
tools/extract-cards.js         CLI: build cards.json from an OPTCGSim install
docs/screenshots/
```

## How the pieces talk

The window loads `https://app.local/`. `LocalApi` answers those requests itself, with no web server and no open ports:

| Endpoint | Returns |
| --- | --- |
| `/` and static paths | files embedded from `wwwroot/` |
| `/api/info` | app name and the logs folder in use |
| `/api/logs` | finished logs (`*.log`, never `*.partial.log`) |
| `/api/log?name=` | one log's text |
| `/api/sim` | the sim's game-data files with size and modified time |
| `/api/sim/file?name=assets\|dll\|translation` | raw bytes of `resources.assets`, `Assembly-CSharp.dll`, `TRANSLATION.txt` |

## Card database

`js/card-extractor.js` rebuilds the card database from the sim at runtime:

1. It reads the .NET metadata in `Assembly-CSharp.dll` to learn the exact layout of the sim's card classes (`CardDefinition`, `ActV3Base`, …) and enums (traits, colours).
2. It deserializes every card record in `resources.assets` with that layout.
3. It turns each card into a compact entry: stats, keywords, roles (ramp, removal, draw, search, extra turn), event-counter value and cost, and readable effect text.

The app fingerprints those files (size and modified time). When the fingerprint changes, meaning the sim was updated, the database is rebuilt and cached in IndexedDB.

To produce a `cards.json` yourself (for example, to run the UI in a plain browser):

```bash
node tools/extract-cards.js "C:\path\to\OPTCGSim\Builds_Windows"
# -> src/DurrtyOPTCGCoach/wwwroot/data/cards.json  (git-ignored)
```

## Working on the UI without the exe

The UI also runs in a normal browser, minus the auto-sync:

```bash
cd src/DurrtyOPTCGCoach/wwwroot
python -m http.server 8000      # or any static server
```

Open http://localhost:8000, drop `.log` files from `CombatLogs\AutoSaved` onto the Game log tab, and the UI uses `data/cards.json` if you generated one.

## Code style

```bash
npx prettier --write "src/DurrtyOPTCGCoach/wwwroot/**/*.{js,css,html}"
```

## Releasing

1. Bump `<Version>` in `src/DurrtyOPTCGCoach/DurrtyOPTCGCoach.csproj`.
2. Run `build.bat`.
3. Create a GitHub release and attach `Durrty OPTCG Coach.exe` from the main folder.
