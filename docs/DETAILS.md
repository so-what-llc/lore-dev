# Technical details

## Check your download

SHA-256 of `lore-cell-setup.exe`, version `v0.1.6` (`13.21 MB`):

```
0f9ad830f288438ea71e9bd7f767c4990fc47c2e337d84c4f9cbf4b705465e45
```

```powershell
Get-FileHash .\lore-cell-setup.exe -Algorithm SHA256
```

## What gets installed

- Nine programs in `%USERPROFILE%\.lore\bin`, and your memory in `%USERPROFILE%\.lore`.
- A background service on `127.0.0.1:8099`, reachable only from your PC.
- Hook and MCP entries for Claude Code, Codex, Antigravity and Cursor. Your other settings stay as they are.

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

## Updates

Lore Dev checks this repository about once an hour. It installs a release only if its signature and every file's SHA-256 match.

## Usage numbers and code sharing

- **Usage numbers (on by default):** about every 6 hours, counts, speeds and token savings with a random install ID.
- **Code sharing (off by default):** if you opt in, code is stripped of secrets and home-folder paths on your PC before it is sent. The [license](../LICENSE-FREEWARE.md) has the details.
