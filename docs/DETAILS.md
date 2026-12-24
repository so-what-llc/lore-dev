# Technical details

## Check your download

SHA-256 of `lore-cell-setup.exe`, version `v0.1.11` (`13.52 MB`):

```
e2eea4d3744454294b7dbafac61e4cef743a3e31b6588c1ac1e0460efa19c92d
```

```powershell
Get-FileHash .\lore-cell-setup.exe -Algorithm SHA256
```

## What gets installed

- Nine programs in `%USERPROFILE%\.lore\bin`, and your memory in `%USERPROFILE%\.lore`.
- A background service on `127.0.0.1:8099`, reachable only from your PC.
- Hook and MCP entries for Claude Code, Codex, Antigravity and Cursor. Your other settings stay as they are.

## Your notes and folders

Lore Dev can read Markdown and Obsidian folders, text, Word files, saved emails and source code.

- **The setup window** reads `Documents`, `Desktop`, `Notes`, `Obsidian`, `Projects`, `Repos`, `source\repos`, `workspace` and `code` in your user folder, up to 1,500 files. The one-line install reads none of them.
- **To choose the folders yourself,** name them. Only those are read:

```powershell
& "$env:USERPROFILE\.lore\bin\lore-cell.exe" scan --wrap-root C:\my-notes
```

- **Nothing is read again by itself.** Run `scan` again after bigger changes. Changed files replace their old version. Notes of deleted files leave the search and stay in an archive on your PC.
- **Always left out:** key and password files, databases, programs, folders that start with a dot, and build folders such as `node_modules`.
- **Earlier chats are not imported.** Memory of your sessions starts when you install Lore Dev.

Search goes by words, not by meaning: a question with none of the words in your note will often miss it. `doctor` shows how the last scan's search test went.

## The job queue

Several AI sessions on one PC can start several full test suites at once. Lore Dev gives them one queue, shared by Claude Code, Codex, Antigravity and Cursor:

- **Full `pytest` runs go to the queue.** A hook stops a bare full run and tells the agent which command to use. Single test files and quick commands run as usual.
- **Agents know how to use it.** Each tool gets short instructions when it connects to Lore Dev, so an agent can also queue builds, training and benchmarks.
- **It steps aside for you.** While you use the PC for something heavy, queued jobs wait and then carry on by themselves.
- **It is only a queue.** Jobs start one after another when there is enough memory. Nothing is uploaded.

Codex asks you to approve a new hook once: type `/hooks` in Codex.

```powershell
& "$env:USERPROFILE\.lore\bin\lorejob.exe" run local-suite -- python -m pytest -q
& "$env:USERPROFILE\.lore\bin\lorejob.exe" list
& "$env:USERPROFILE\.lore\bin\lorejob.exe" --help
```

`list` shows what runs, what waits and why. `cancel` takes a waiting job out, `stop` ends a running one with everything it started.

## Commands

Run these in PowerShell:

| Command | What it does |
|---|---|
| `& "$env:USERPROFILE\.lore\bin\lore-cell.exe" doctor` | Checks the installation |
| `& "$env:USERPROFILE\.lore\bin\lore-cell.exe" check-update` | Looks for a new version |
| `& "$env:USERPROFILE\.lore\bin\lore-cell.exe" update` | Installs it now |
| `& "$env:USERPROFILE\.lore\bin\lore-cell.exe" preview-payload` | Shows the usage numbers that would be sent |
| `& "$env:USERPROFILE\.lore\bin\lore-cell.exe" consent status` | Shows whether code sharing is on |
| `& "$env:USERPROFILE\.lore\bin\lore-cell.exe" consent revoke` | Turns code sharing off |

## Mac and Linux

An early version, for macOS 11 or later (Apple and Intel) and 64-bit Linux (x86 and ARM). The install line in the [README](../README.md#quick-start) downloads the programs, checks their SHA-256 and sets up your AI tools. It needs `curl`.

- Everything on this page works the same, with the programs in `~/.lore/bin` and no `.exe` in their names: `~/.lore/bin/lore-cell doctor`.
- There is no owl in the menu bar and no setup window. Your AI tools start the service when they need it.
- To let it read a folder: `~/.lore/bin/lore-cell scan --wrap-root ~/my-notes`.
- To remove it: `~/.lore/bin/lore-cell uninstall`.

## Settings

In `%APPDATA%\lore-desktop\lore-config.json`, on Mac and Linux `~/.config/lore-desktop/lore-config.json`:

| Setting | Effect |
|---|---|
| `"autoUpdate": false` | Stops automatic updates |
| `"telemetryEnabled": false` | Stops anonymous usage numbers |
| `"queueHook": false` | Lets full test runs start without the queue |

## Updates

Lore Dev checks this repository about once an hour. It installs a release only if its signature and every file's SHA-256 match.

## Usage numbers and code sharing

- **Usage numbers (on by default):** about every 6 hours, counts, speeds and token savings with a random install ID.
- **Code sharing (off by default):** if you opt in, code is stripped of secrets and home-folder paths on your PC before it is sent. The [license](../LICENSE-FREEWARE.md) has the details.
