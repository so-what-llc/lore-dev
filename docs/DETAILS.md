# Technical details

## Check your download

SHA-256 of `lore-cell-setup.exe`, version `v0.1.10` (`13.45 MB`):

```
e0651399bfc69768b33b697a6e6009df1452d2837fe0fdda6d5ee9fb210d0533
```

```powershell
Get-FileHash .\lore-cell-setup.exe -Algorithm SHA256
```

## What gets installed

- Nine programs in `%USERPROFILE%\.lore\bin`, and your memory in `%USERPROFILE%\.lore`.
- A background service on `127.0.0.1:8099`, reachable only from your PC.
- Hook and MCP entries for Claude Code, Codex, Antigravity and Cursor. Your other settings stay as they are.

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

## Settings

In `%APPDATA%\lore-desktop\lore-config.json`:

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
