# AI Research Agent Kit

A curated, modular collection of **falsification-first research skills, headless cloud GPU guardrails, and cross-model orchestration plugins** for AI coding and research agents (**Google Antigravity**, **Claude Code**, **OpenAI Codex CLI**, and **Cursor**).

Each tool lives in its own focused, zero-bloat repository so you can install any single component standalone or combine the full stack end-to-end.

---

## Collection Overview

| Repository | Layer | Format | What It Enforces / Provides |
| :--- | :--- | :--- | :--- |
| [**`academic-research-skill`**](https://github.com/Zer0Echo/academic-research-skill) | Scientific Methodology & Writing (`Gates 0-5`) | Agent Skill (`SKILL.md` + `references/`) | Pre-method oracle bottleneck probes, 2-year CCF-A alignment, full-lineage anti-leakage hygiene, steelmanned official baselines, 10k paired bootstrap CIs, plain deductive prose, and De-AI `#1F4E78` print-ink scientific figures. |
| [**`codex_antigravity_collab`**](https://github.com/Zer0Echo/codex_antigravity_collab) | Cross-Model Referee & Engineering (`Gemini + GPT`) | Antigravity Plugin (`MCP` + `Rules` + `Skill`) | Zero-dependency Python 3 stdlib Hybrid Sync/Async MCP bridge orchestrating OpenAI Codex CLI from Google Antigravity for `Builder != Referee` receipt audits, `LaTeX <-> code` proof checks, `Proven-by-Run` reviews, Dual-Engine Bakeoff & Graft, and Reviewer #2 red-teaming. |
| [**`google-colab-cli-skill`**](https://github.com/Zer0Echo/google-colab-cli-skill) | Cloud Compute & Runtime Safety | Agent Skill (`SKILL.md`) | Headless `--auth=adc` authentication (zero macOS Keychain popups or Linux D-Bus keyring crashes), `BUSY`-kernel liveness against idle VM reclamation, non-blocking `ssh`/`ls` telemetry, and dual compute-unit teardown. |

---

## How the Stack Interlocks Across a Research Lifecycle

```mermaid
flowchart LR
    subgraph Compute["Cloud GPU Execution"]
        C["google-colab-cli-skill<br/>Headless ADC + BUSY Liveness"]
    end

    subgraph Rigor["Falsification Stage-Gates (Gates 0-4)"]
        G0["Gate 0: Oracle Bottleneck Probe"]
        G1["Gate 1: CCF-A & Anti-Leakage Hygiene"]
        G2["Gate 2: Steelmanned Baselines & Trivial Floors"]
        G3["Gate 3: Held-Out Freeze & Scaling Parity"]
        G4["Gate 4: Negative Controls & 10k Paired Bootstrap"]
        G0 --> G1 --> G2 --> G3 --> G4
    end

    subgraph Referee["Cross-Family Verification (Builder != Referee)"]
        X["codex_antigravity_collab<br/>Proven-by-Run Audit & Proof Check"]
    end

    subgraph Paper["Manuscript & Visuals (Gate 5)"]
        G5["academic-research-skill<br/>Deductive Plain Prose & #1F4E78 Print-Ink Plots"]
    end

    C <--> Rigor
    G4 <--> X
    X --> G5
```

---

## Quick Start

### Option A: One-Command Collection Installer (macOS / Linux / WSL2)

Clone this hub repository and run the idempotent installer (`scripts/install.sh` clones missing repositories, fast-forwards existing Git checkouts, and never overwrites non-Git directories):

```bash
git clone https://github.com/Zer0Echo/ai-research-agent-kit.git
cd ai-research-agent-kit

# Install full stack for Google Antigravity (skills + codex-collab plugin)
sh scripts/install.sh --target antigravity

# Or install the standalone skills for Claude Code / Codex CLI / Cursor
sh scripts/install.sh --target claude
sh scripts/install.sh --target codex
```

To install only specific components, pass `--only`:

```bash
sh scripts/install.sh --target antigravity --only academic-research,codex-collab
```

### Option B: Install Individual Repositories Directly

#### 1. `academic-research-skill`
```bash
# Google Antigravity
git clone https://github.com/Zer0Echo/academic-research-skill.git ~/.gemini/config/skills/academic-research

# Claude Code
git clone https://github.com/Zer0Echo/academic-research-skill.git ~/.claude/skills/academic-research

# OpenAI Codex CLI / Cursor
git clone https://github.com/Zer0Echo/academic-research-skill.git ~/.agents/skills/academic-research
```

#### 2. `codex_antigravity_collab` (Google Antigravity Plugin)
```bash
git clone https://github.com/Zer0Echo/codex_antigravity_collab.git ~/.gemini/config/plugins/codex-collab
```

#### 3. `google-colab-cli-skill`
```bash
# Google Antigravity
git clone https://github.com/Zer0Echo/google-colab-cli-skill.git ~/.gemini/config/skills/google-colab-cli

# Claude Code
git clone https://github.com/Zer0Echo/google-colab-cli-skill.git ~/.claude/skills/google-colab-cli

# OpenAI Codex CLI / Cursor
git clone https://github.com/Zer0Echo/google-colab-cli-skill.git ~/.agents/skills/google-colab-cli
```

---

## Platform Compatibility

| Component | macOS | Linux | Windows (WSL2) | Windows (Native PowerShell/CMD) |
| :--- | :---: | :---: | :---: | :---: |
| **`academic-research-skill`** | Yes | Yes | Yes | Yes |
| **`google-colab-cli-skill`** | Yes | Yes | Yes | Partial (replace `</dev/null` outside WSL/Git Bash) |
| **`codex_antigravity_collab`** | Yes | Yes | Yes | Requires WSL2 (`fcntl` / POSIX process groups) |

---

## Design Principles

1. **Falsification Over Confirmation Bias**: Every research workflow tests trivial floors, oracle upper bounds, and structure-destroying negative controls before celebrating headline metrics or drafting prose.
2. **Cross-Family `Builder != Referee`**: High-stakes proofs, data-leakage audits, and raw experiment receipts are verified by an independent clean-room agent (ideally across distinct model families via `codex_antigravity_collab`) using the `Proven-by-Run` standard.
3. **Single-Purpose Modularity**: Each capability ships in its own repository with zero cross-repo lock-in. Enable only the components relevant to your workflow.
4. **Progressive Context Disclosure**: Top-level `SKILL.md` and `AGENTS.md` files stay compact, loading deep operational manuals (`references/`) only at the exact lifecycle stage that needs them.

---

## License

All repositories in this collection are released under the [MIT License](./LICENSE).
