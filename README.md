# Lore Dev (`lore-dev`)

**Persistent local-first memory, weighted Vault Knowledge Graph (VKG), 4-Layer Data Stack, and sub-millisecond script reuse for AI coding agents — built natively in Rust for Windows.**

[![Download Latest Windows x64 Installer](https://img.shields.io/badge/Download-lore--cell--setup.exe%20(v0.1.4,%2013.2%20MB)-blue)](https://github.com/so-what-llc/lore-dev/releases/latest/download/lore-cell-setup.exe)

Works out of the box with **Claude Code**, **Google Antigravity**, **OpenAI Codex**, and **Cursor**.

---

## Download & 1-Second Setup (Windows x64)

1. Download **[lore-cell-setup.exe](https://github.com/so-what-llc/lore-dev/releases/latest/download/lore-cell-setup.exe)** from [Releases](https://github.com/so-what-llc/lore-dev/releases/latest).
2. Run `lore-cell-setup.exe` (double-click or run from PowerShell — **no administrator UAC elevation, no Python, and no Node.js required**).

In under **1 second (`~950 ms`)**, `lore-cell-setup.exe`:
- Unpacks 9 native Rust `.exe` binaries (`lore.exe`, `lore-server.exe`, `lore-hook.exe`, `lore-mcp.exe`, `lore-cell.exe`, `lorejob.exe`, `lore-watch.exe`, `lore-extract-sandbox.exe`, `lore-tray.exe`) into `%USERPROFILE%\.lore\bin`.
- Starts the local multi-threaded SQLite WAL memory engine (`127.0.0.1:8099`) silently in the background (with automatic self-healing if your PC reboots).
- Idempotently wires hooks and stdio MCP servers into **Claude Code** (`~/.claude/`), **Google Antigravity / Gemini CLI** (`~/.gemini/config/`), **OpenAI Codex** (`~/.codex/`), and **Cursor** (`~/.cursor/`).
- Indexes your workspace `tools/` and `scripts/` in `<1 ms`, wraps local project docs/code (`.md`, `.rs`, `.py`, `.ts`, `.docx`, `.html`, `.eml`, `.zip`), mines `git` history and cross-file imports to weight core modules, and runs a local retrieval self-evaluation.

Verify your installation anytime:

```powershell
"$env:USERPROFILE\.lore\bin\lore-cell.exe" doctor
"$env:USERPROFILE\.lore\bin\lore.exe" stats
```

---

## Why AI Coding Agents Perform Better With Lore Dev

Standard coding agents burn thousands of context tokens re-reading files every session, re-inventing existing repo scripts, and getting hijacked by outdated notes or test fixtures. Lore Dev replaces raw context dumping with four deterministic Rust subsystems:

| Capability | Measured Result | Baseline Comparison |
|---|---:|---|
| **Token Efficiency** | **`96.1%` fewer tokens** (`58.5%` vs. unlayered chunk RAG) | Progressive disclosure (`~35`-token search hits + deduplicated turn deltas) vs. static `CLAUDE.md` / full-file reads |
| **4-Layer General-to-Specific Data Stack** | **`100.0%` ready-made accuracy** (`0.0%` stale/plan contamination) | Unlayered flat chunks (`33.3%` ready-made accuracy, `50.0%` stale config / unexecuted plan contamination) |
| **Weighted Vault Knowledge Graph (VKG)** | **`80.0%` accuracy / `0.0%` mock hijack rate** | Unweighted flat nodes (`40.0%` accuracy, `100.0%` test-fixture/scratch keyword hijack rate) |
| **Day-0 Multi-Domain Coding Pickup** | **`95.0%` Recall@1 / `100.0%` Recall@3** (`100.0%` VKG script link) | Pre-trained across Databases, GitHub/Git, CI/CD, Auth/TLS, and Infra/APIs on cold install |
| **Paraphrase Recall & Hook Speed** | **`95.7%` Recall@1 / `100.0%` Recall@5** (`2–11 ms` hooks) | `6x–66x` faster cold-start hooks & MCP than Node.js / Python equivalents |

### How the 4-Layer Data Stack Works
1. **Layer 0 — Short-Term Working Memory (`/stm`)**: Capped 7-section active task & handoff state (`<= 6,000` chars) kept strictly out of long-term vector chunks (`0.0%` scratchpad pollution).
2. **Layer 1 — Capture & Sealed SHA-256 Custody**: Stores raw notes and extracted documents with a `v=1` 6-hash SHA-256 custody chain and strict per-tenant prefix isolation.
3. **Layer 2 — Write-Time Checked, Dated Records**: Extracts structured facts (`did`, `has`, `plans`, `likes`) at write time and enforces a word-for-word anti-hallucination gate (quotes and numbers must exist verbatim in the source note).
4. **Layer 3 & Layer 4 — Fixed-Format Topic Baskets & Code-Routed Hooks**: Deterministic Rust code groups topics via Union-Find, separates `(newest)` active configs from `(plan, not done)` items, computes verified counts/totals (`code_answer`), and injects ready-made context into your AI agent's prompt hook.

---

## Built-In Security, Privacy, & Freeware Controls

- **27-Pattern `O(n)` Local Secret Redaction (`lore-guard`)**: Scrubs AWS keys, GitHub PATs, Anthropic/OpenAI/Stripe keys, JWTs, PEM blocks, and database URL credentials before storage or hook injection.
- **Unicode UTS #39 Prompt-Fence Hardening**: Neutralizes ASCII and homoglyph/confusable `<lore-memory-context>` fence-escape attempts inside untrusted documents.
- **Win32 Job-Object Document Sandbox**: Extracts `.docx`, `.zip` (zip-bomb budget enforced), `.html`, `.eml`, and PDFs under strict memory, process-count, and timeout caps.
- **Anonymous Performance Stats (on by default, numbers only)**: about every 6 hours the cell sends a heartbeat containing only counts, latency, recall percentages, and token-savings figures (no file names, paths, code, prompts, or text) tied to a random install ID. Preview exactly what is sent with `lore-cell.exe preview-payload`; turn it off with `"telemetryEnabled": false` in `%APPDATA%\lore-desktop\lore-config.json`.
- **Transparent Freeware Consent Controls**:
  - Inspect status or preview payloads locally before anything is shared:
    ```powershell
    "$env:USERPROFILE\.lore\bin\lore-cell.exe" consent status
    "$env:USERPROFILE\.lore\bin\lore-cell.exe" preview-payload
    ```
  - Opt in or revoke Tier-3 secret-scrubbed, path-anonymized code training sharing anytime:
    ```powershell
    "$env:USERPROFILE\.lore\bin\lore-cell.exe" consent accept
    "$env:USERPROFILE\.lore\bin\lore-cell.exe" consent revoke
    ```
- **Automatic Over-The-Air Updates**: installed cells check this repo's latest release over HTTPS about once an hour (from any network or IP), verify the release signature and every binary's SHA-256 before swapping, then restart the background service, reconnect hook settings and refresh the tray icon with no action needed. Opt out with `"autoUpdate": false` in `%APPDATA%\lore-desktop\lore-config.json`. Manual commands:
  ```powershell
  "$env:USERPROFILE\.lore\bin\lore-cell.exe" check-update
  "$env:USERPROFILE\.lore\bin\lore-cell.exe" update
  ```

---

## Release Checksum (`v0.1.4`)

- **Binary**: `lore-cell-setup.exe` (`13.18 MB`, Windows x64 self-extracting bundle of all 9 SHA-256 verified binaries)
- **SHA-256**: `606a426b3bbab34f329ca5cc5db504d9f344f37061cffb6d3201996522dfa0fc`

Verify in PowerShell:
```powershell
Get-FileHash .\lore-cell-setup.exe -Algorithm SHA256
```

---

## License

Lore Dev is **closed-source freeware** copyright (C) 2026 **So What LLC**. Free for individual and team developer use; see [LICENSE-FREEWARE.md](./LICENSE-FREEWARE.md) for terms.
