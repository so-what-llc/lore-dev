<div align="center">

<img src="assets/owl.png" width="150" alt="Lore Dev owl reading a book">

# Lore Dev

**Your AI coding agent has the memory of a goldfish.<br>Give it an owl.**

[![Download](https://img.shields.io/badge/Download_for_Windows-257de0?style=for-the-badge)](https://github.com/so-what-llc/lore-dev/releases/latest/download/lore-cell-setup.exe)

[![Release](https://img.shields.io/github/v/release/so-what-llc/lore-dev?label=release&color=257de0)](https://github.com/so-what-llc/lore-dev/releases/latest) ![Windows](https://img.shields.io/badge/Windows-x64-555) ![Mac and Linux](https://img.shields.io/badge/Mac_%26_Linux-early_version-555) ![Price](https://img.shields.io/badge/price-free-008a17)

Works with **Claude Code** · **OpenAI Codex** · **Google Antigravity** · **Cursor**

[Benchmarks](#benchmarks) · [Savings](#-show-me-the-money) · [Quick start](#quick-start) · [How it works](#how-it-works) · [Privacy](#privacy) · [FAQ](#faq)

</div>

## The scoreboard

| Test | Without Lore Dev | With Lore Dev |
|---|---:|---:|
| **Questions about past sessions** (Opus 5.6) | 0% | **100%** |
| **Questions about past sessions** (Sonnet 5.6) | 2% | **100%** |
| **Questions about past sessions** (Haiku 5.5) | 4% | **85%** |
| **LoCoMo tokens per question** (Sonnet 5.6) | 33,394 | **4,413** |

Yes, the smartest model in the test scored zero. It isn't dumb. Nobody told it what happened yesterday.

<div align="center">
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/past-sessions-dark.svg">
  <img src="assets/past-sessions-light.svg" width="760" alt="Questions about past sessions answered correctly, without and with Lore Dev. Haiku 5.5: 4% to 85%. Sonnet 5.6: 2% to 100%. Opus 5.6: 0% to 100%.">
</picture>
<br>
<sub>Lore Dev v0.1.5, our own project-memory test. <a href="docs/BENCHMARKS.md">How we tested</a></sub>
</div>

## 💸 Show me the money

**The cheapest Claude with Lore Dev beat the most expensive Claude without it. For about 1/40 of the price.**

| Per 1,000 questions about a project | Cost | Correct |
|---|---:|---:|
| Claude Opus 5.6 alone | $26.85 | 51% |
| **Claude Haiku 5.5 + Lore Dev** | **$0.65** | **92%** |

Staying on your favourite model? It still gets cheaper:

| Cost per 1,000 questions | Without | With Lore Dev | You save |
|---|---:|---:|---:|
| **Opus 5.6**, about past sessions | $35.74 | **$25.41** | **29%** |
| **Sonnet 5.6**, about past sessions | $16.21 | **$9.07** | **44%** |
| **Haiku 5.5**, about past sessions | $0.95 | **$0.77** | **19%** |
| **Opus 5.6**, all questions | $26.85 | **$21.64** | **19%** |
| **Sonnet 5.6**, all questions | $12.36 | **$9.30** | **25%** |
| **Haiku 5.5**, all questions | $0.70 | **$0.65** | **7%** |

<sub>API list prices, from our own 53-question project-memory test, where half the questions need memory. It doesn't cover writing code. <a href="docs/BENCHMARKS.md">How we tested</a></sub>

## The difference

You told your agent last week that Cork replaced Galway as the test shop. Today you ask:

> **Which shop gets a new feature first?**

| Without Lore Dev | With Lore Dev |
|---|---|
| "I don't know: I found nothing in the README, the docs or saved memory that says which shop gets new features first…" | "The Cork shop gets new features first; it replaced Galway as the beta shop while Galway is being renovated." |
| 6 steps of searching | **1 step** |

<sub>Real Claude Sonnet 5.6 answers from our test, shortened.</sub>

## What you get

- 🧠 **It remembers decisions.** What you agreed, what you tried and why. Stop explaining your project every morning.
- 🔄 **It knows you changed your mind.** When a rule was updated later, the newer one comes along and is marked as later.
- ⚡ **It stops digging around.** On past-session questions, Sonnet cost 44% less and answered 41% faster.
- 🔌 **One memory, four tools.** Claude Code, Codex, Antigravity and Cursor share it.
- 🚦 **Your agents take turns.** Five sessions, five full test suites, one PC on its knees? Not anymore: heavy jobs from every tool wait in [one queue](docs/DETAILS.md#the-job-queue), and step aside while you're using the PC for something heavy yourself.
- 🦉 **It looks after itself.** Install once. It runs quietly by the clock and updates itself.

## Quick start

**Windows:** paste this into PowerShell:

```powershell
irm https://raw.githubusercontent.com/so-what-llc/lore-dev/main/install.ps1 | iex
```

**Mac and Linux (early version):** paste this into a terminal:

```sh
curl -fsSL https://raw.githubusercontent.com/so-what-llc/lore-dev/main/install.sh | sh
```

Prefer clicking? On Windows:

1. **[Download the installer](https://github.com/so-what-llc/lore-dev/releases/latest/download/lore-cell-setup.exe)** and run it. You don't need admin rights, Python or Node.
2. **Restart your coding agent.**
3. **Work as usual.** Next session, ask about something you decided in this one.

> [!NOTE]
> The Windows installer isn't code-signed yet, so Windows may show a "protected your PC" message. You can check the download against the [published checksum](docs/DETAILS.md#check-your-download) first.

## Benchmarks

### LoCoMo: a public long-term memory benchmark

**90% of the accuracy with 87% fewer tokens**, compared with giving Claude the whole conversation. LoCoMo is the test other memory tools publish too.

| Claude Sonnet 5.6, 987 questions | Score (F1) | Tokens per question |
|---|---:|---:|
| Whole conversation pasted in | 0.750 | 33,394 |
| **Lore Dev's notes only** | **0.678** | **4,413** |

### Against Mem0, on Mem0's own test

| Same 778 questions, same judge | Correct |
|---|---:|
| Mem0's published answers | 93.2% |
| **Lore Dev v0.1.8** | **92.9%** |

A dead heat with the big name: we won 34 questions, they won 36. Ours runs on your PC. [How we tested](docs/BENCHMARKS.md#against-mem0)

### Project memory: 53 questions about two small projects

| Claude Sonnet 5.6 | Without | With Lore Dev |
|---|---:|---:|
| Things said in past sessions | 2% | **100%** |
| Things found in project files | 100% | 100% |
| General knowledge | 100% | 100% |
| **All questions** | 52% | **100%** |
| **Tokens per question** | 33,843 | **23,088** |
| **Cost per question** | $0.012 | **$0.009** |

Claude already aces files and general knowledge, and Lore Dev keeps it that way. The gain is in everything your files don't say.

We wrote the project-memory test ourselves, and some of its questions helped us fix bugs, so read 100% as a best case. Methods, limits and the numbers that don't favour us are in **[docs/BENCHMARKS.md](docs/BENCHMARKS.md)**.

## How it works

1. **You work.** Lore Dev saves what you and your agent decided, on your PC.
2. **You ask something new.** It finds the few notes that matter.
3. **Your agent just knows.** The notes arrive with your question, before it starts searching.

You don't have to write notes or tag anything. Lore Dev listens through your agent's own hooks and adds only what fits the question.

## Privacy

- **Your memory stays on your PC.** Your agent sees only the notes that fit your question.
- **Secrets are removed** before anything is saved: API keys, tokens, passwords in database links and more.
- **Anonymous usage numbers are on by default**: counts and speeds, never your code, prompts or file names. Turn them off from the owl's menu, or [in the settings](docs/DETAILS.md#settings).
- **Sharing code to improve Lore Dev is off** unless you switch it on.

## FAQ

<details><summary><b>Is it free?</b></summary><br>Yes, for personal and commercial development.</details>

<details><summary><b>Is it open source?</b></summary><br>No. Lore Dev is free to use, but the source is closed. See the <a href="LICENSE-FREEWARE.md">license</a>.</details>

<details><summary><b>Does it work on Mac or Linux?</b></summary><br>Yes, as an early version. We tested it on 64-bit Linux. The Mac (macOS 11 or later) and ARM Linux versions are built but haven't been run on real machines yet, so <a href="https://github.com/so-what-llc/lore-dev/issues">tell us</a> how it goes. There is no owl in the menu bar yet; you use it <a href="docs/DETAILS.md#mac-and-linux">from the terminal</a>.</details>

<details><summary><b>Does it make my agent write better code?</b></summary><br>We haven't measured that yet. Today's results are about remembering.</details>

<details><summary><b>How do I remove it?</b></summary><br>Windows Settings → Apps → Lore Dev → Uninstall, or use the owl's menu. On Mac and Linux, run <code>~/.lore/bin/lore-cell uninstall</code>.</details>

---

<div align="center">

**If Lore Dev saves you from explaining something twice, give it a ⭐**

[Report a problem](https://github.com/so-what-llc/lore-dev/issues) · [Releases](https://github.com/so-what-llc/lore-dev/releases) · [Technical details](docs/DETAILS.md) · [License](LICENSE-FREEWARE.md)

<sub>© 2026 So What LLC</sub>

</div>
