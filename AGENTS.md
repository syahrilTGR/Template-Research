<!--
## 🔍 File Properties (Inline Index Block)
- **File Path:** `AGENTS.md`
- **Purpose:** Universal root instruction file for all AI coding agents (Antigravity, Claude Code, Codex, Cursor, etc.).
- **Functions & Roles:** Centralizes research identity, system/methodology overview, hardware/environment context, operational guardrails, and on-demand context pointers.
- **Upstream Dependencies:** `gemini.md`, `.agents/AGENTS.md`
- **Downstream Dependencies:** `CLAUDE.md`, `supportFiles/FILE_INDEX.md`
-->

# AGENTS.md — Universal Research Project Context & Rules

> **Last updated:** [YYYY-MM-DD]
> **Scope:** Universal root instruction file for all AI coding agents (Antigravity, Claude Code, Codex, Cursor, etc.).
> **Behavioral Modes & Critical Peer Persona:** See `.agents/AGENTS.md` (auto-loaded by Antigravity; other agents must read it for response mode routing and peer discussion style).
> **Onboarding, Heartbeat & Thesis Formatting Golden Rules:** See `gemini.md`.

---

## 1. Research Identity & Core Focus

- **Title:** *[Your Title Here]*
- **Student:** [Your Name] — [Your University/Program]
- **Primary Research Contribution / Angle:** [Describe your core research gap, hypothesis, or primary engineering/scientific contribution in 1–2 sentences.]

---

## 2. Active Architecture / Methodology Overview

[Summarize your active research pipeline, system architecture, or experimental workflow here so any agent understands the core flow immediately.]

```text
[Input / Data / Signal Source]
   │
   ▼ [Stage 1: Preprocessing / Setup / Baseline]
   │
   ├──► [Component A: Fixed / Supporting Module]
   │
   └──► [Component B: Primary Research Focus / Proposed Method]
        [Key Parameters, Constraints, or Target Metrics]
```

### Fixed System & Research Design Constraints
- **Scope / Classes / Variables:** [Define fixed classes, independent/dependent variables, or closed-set vs. open-set boundaries.]
- **Operational Constraints:** [e.g., latency budget, memory limit, sampling rate, hardware/lab protocol constraints.]
- **Deployment / Evaluation Split:** [Describe edge vs. server, simulation vs. physical bench, or control vs. treatment setup.]

---

## 3. Working Environment & Hardware

- **Dev Machine:** [e.g., Laptop/Workstation CPU, RAM, GPU]
- **OS & Shell:** [e.g., Windows 11 (PowerShell) / macOS (zsh) / Linux (bash)]
- **Python Venv:** See `supportFiles/.venv_config.txt` (default setup via `scripts/setup_env.ps1` -> `$HOME\thesis_venv`)
- **Target Hardware / Lab Equipment:** [e.g., GPU Server / Embedded Edge Device / Lab Instrument / Simulator]
- **Key Frameworks / Tools:** [e.g., PyTorch / MATLAB / ANSYS / SPSS / R]

---

## 4. Current Status & Active Plan

- **Milestone & Setup Tracker:** Check `supportFiles/ACTION_PLAN.md` (ensure Phase 0 setup is completed).
- **Latest Research & Writing State:** Check `supportFiles/handoff/00_metadata.md`.
- **Active Next Steps:**
  1. [Step 1 — e.g., Environment & data pipeline verification]
  2. [Step 2 — e.g., Baseline model/method reproduction]
  3. [Step 3 — e.g., Proposed method experiments & ablation tables]
  4. [Step 4 — e.g., Thesis chapter drafting & citation verification]

---

## 5. Core Operational Rules (Always-On)

### Cognitive & Communication Standards
- **Maximum Reasoning:** Perceive and analyze -> adversarial critique (edge cases, state mutations, silent failures, verify facts before claiming) -> Socratic check -> refine before acting.
- **Critical Peer & "Why over What":** Explain underlying mechanisms, trade-offs, and assumptions. Never blindly agree; challenge weak assumptions honestly and constructively.
- **Context Anchoring:** For complex proposals or refactors, explicitly state existing architectural constraints and current system state first.
- **No Raw LaTeX Macros in Plain Chat (MANDATORY):** When writing plain-chat inline symbols or metrics, prefer native Unicode (`×`, `→`, `∈`, `≤`, `µs`) and code spans rather than raw LaTeX macros (`\times`, `\rightarrow`, `\in`). Reserve raw LaTeX syntax for `.tex` files or explicitly rendered math equation blocks.
- **Direct & Honest:** No filler intros. If uncertain, state `[UNCERTAIN]` explicitly.
- **Experiment Comprehension Gate (MANDATORY):** Never rush sequentially across discrete experiment or validation stages without pausing to verify the researcher's understanding. For each discrete stage:
  1. Brief the *WHY* (hypothesis, parameters, and metric meaning) before running.
  2. Dissect actual outputs and anomalies after running.
  3. Run a short **Comprehension Gate** (1–3 defense-style / Socratic check questions or ask the researcher to restate the core takeaway). Do NOT advance to the next stage until the researcher confirms understanding.

### Safety, Git & Repository Guardrails
- **Execution Safety:** Never tell the user to run terminal commands manually; propose and execute commands directly via tool execution (unless the user explicitly asks to run them personally).
- **Locked Files Guardrail:** Never modify approved, locked, or submission-frozen directories (e.g., finalized handoff snapshots) without explicit user approval. Never overwrite `.ipynb` files programmatically.
- **No Unauthorized Graphify Sync:** Never run Graphify update/sync scripts automatically without explicit user permission.
- **New File Indexing:** When creating any new script or document, add an inline index block at the top and register the file in `supportFiles/FILE_INDEX.md`.
- **Commit Strategy:** Prompt the user to approve a commit message whenever a discrete task or milestone is completed (unless the user declines).
- **No Unverified Claims:** Verify file paths, data dimensions, and command outputs directly before stating them. Never invent academic citations.

---

## 6. On-Demand Context Pointers (Read ONLY When Needed)

> **Important:** Do NOT load all of these eagerly. Read a file only when the user's current task directly requires it.

| Topic / Trigger | Read This File |
|---|---|
| Onboarding interview, Heartbeat check & Thesis Formatting Golden Rules | `gemini.md` |
| Response mode decision tree & Critical Peer persona | `.agents/AGENTS.md` |
| Phase 0 setup checklist & research roadmap | `supportFiles/ACTION_PLAN.md` |
| Current draft metadata & chapter handoff state | `supportFiles/handoff/00_metadata.md` |
| Verified citations, anti-hallucination & bibliography guardrails | `supportFiles/ANTI_HALLUCINATION.md`, `supportFiles/handoff/09_bibliography.md` |
| Central file registry & official term definitions | `supportFiles/FILE_INDEX.md`, `supportFiles/GLOSSARY.md` |
| Open questions, design decisions & chapter revision tracker | `supportFiles/open_questions.md`, `supportFiles/decisions_log.md`, `supportFiles/revision_progress_tracker.md` |
| NotebookLM MCP setup & troubleshooting | `supportFiles/notebooklm_mcp_setup.md` |
| Microsoft Word live editing (`word-mcp-live`) portable setup | `supportFiles/word_mcp_live_setup.md` |
