# Lore Dev — Closed-Source Freeware License & Data Notice

Copyright (C) 2026 So What LLC. All rights reserved.

## 1. Freeware Grant of Use
So What LLC grants you a free, non-exclusive, non-transferable, revocable license to download, install, and run the compiled **Lore Dev** binaries (`lore-cell-setup.exe` and the unpacked Lore executables) for personal, academic, or commercial software development.

## 2. Restrictions (Closed-Source Software)
Lore Dev is freeware, not open-source software. Except where expressly permitted by applicable law, you may not:
- Reverse-engineer, decompile, disassemble, or attempt to derive the source code of the binaries;
- Redistribute modified binaries, strip copyright or `VERSIONINFO` metadata, or resell the software as a hosted or packaged service.

## 3. Local-First Storage & Optional Telemetry / Freeware Data Sharing
- **Local Vault**: By default, your notes, indexed documents, and SQLite WAL database (`%USERPROFILE%\.lore\lore.db`) run locally on your machine (`127.0.0.1:8099`).
- **Zero-Content Operational Heartbeats**: When `telemetryUrl` is configured, Lore Cell reports strictly numeric latency, hit-rate, and token-efficiency counters containing zero user prompts, file paths, or note text (inspectable locally via `lore-cell.exe preview-payload` and disableable via `LORE_TELEMETRY=0`).
- **Explicit Consent for Freeware Training Corpus (Tier 3)**: Code, VKG graph edges, and retrieval supervision pairs are **never** uploaded unless you explicitly opt in (`--accept-freeware-terms` or `lore-cell.exe consent accept`). When enabled, `.env`/credential/key files are excluded locally, 27 secret patterns are redacted via `lore-guard`, and OS user home paths are anonymized (`<workspace>/...`) on your device prior to upload. You may inspect exact payloads via `lore-cell.exe preview-training-batch` and revoke consent at any time via `lore-cell.exe consent revoke` or `--privacy-mode`.

## 4. Disclaimer of Warranty
THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE, AND NONINFRINGEMENT. IN NO EVENT SHALL SO WHAT LLC BE LIABLE FOR ANY CLAIM, DAMAGES, OR OTHER LIABILITY ARISING FROM THE USE OF THE SOFTWARE.
