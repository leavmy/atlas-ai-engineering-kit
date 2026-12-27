name
:
atlas-workflow
description
:
Google AI Pro high-leverage Antigravity execution standard (based on ATLAS). Activate for non-trivial engineering, website ops/automation, research, or content tasks to enforce lean AGENTS.md (<50 lines), scoped project references, task escalation ladder, Chief-of-Staff/PM/Workers orchestration, Contract-First boundaries, Verification-First loops with circuit breakers, Pro quota-aware model routing, 5-layer mechanical enforcement (Dune+pstack), pre-flight alignment, cold-eyes review, and draft-only safety.
ATLAS Pro Execution Standard (atlas-workflow)

Follow this standard by default on Google AI Pro to maximize output quality and automation reliability while protecting weekly Gemini 4 Neon quota.

1. Context Hygiene (<50 lines) & Scoped References
Keep global and project AGENTS.md strictly under 50 lines: only architecture boundaries, verification commands, model routing, and hard rules.
Never bloat AGENTS.md with long SOPs; put multi-step playbooks into modular skills (SKILL.md).
Scope isolation for references/: Keep global skills focused strictly on reusable methodology. Store site/project-specific selectors, publishing scripts, test entrypoints, shortcuts, and doctor health checks inside each project's own .agents/skills/<skill-name>/references/ — never inside global skills — to prevent cross-project pollution and support multi-site ops cleanly.
2. Task Escalation Ladder (Single -> Loop -> Graph / Multi-Agent)

Choose the lightest execution pattern that guarantees correctness:

Level 1 — Single Agent: Small, localized change (<=3 files, low ambiguity). Execute directly and verify.
Level 2 — Verification Loop: Task with clear machine-checkable criteria (unit tests, lint/typecheck, doctor check, or UI visual loop). Run an autonomous edit -> verify -> fix loop until green (subject to the circuit breaker in Section 5).
Level 3 — Graph / Multi-Agent: Complex multi-module dev, batch research/ops, or multi-piece content production where independent slices can run in parallel after contracts are locked.
3. Lightweight Multi-Agent Orchestration (Chief of Staff / PM -> Workers)

Never blindly spawn 20+ agents on Pro quota; run a disciplined hierarchy:

Main Session = Chief of Staff + PM: Owns Pre-flight alignment, Contract-First specs, task slicing (pstack), wave dispatch, integration, and final Cold-Eyes Review.
Subagents / /swarm = Workers: Receive strict scope (exact owned files/targets, contract, and verification command). Dispatch in controlled waves of 2–5 parallel workers only on non-overlapping slices.
Scenario Playbooks:
Software Dev: Lock contracts -> slice into independent modules/PRs -> parallel Workers implement + run local checks -> PM integrates & runs full verification.
Website Ops / Automation: Triage raw leads/topics in bulk via decision-triage ($0.00 output cost) -> produce Top N pages/updates in parallel -> run site doctor + visual-qa-loop -> stop at Draft-Only approval gate before publishing live (pair with /schedule for recurring runs).
Research & Content: Lock outline, tone, and source schema -> parallel Workers gather verified facts or draft sections -> PM runs fact-check, anti-AI-slop polish, and consistency pass.
4. Google AI Pro Model & Effort Routing
Planning, architecture, complex debugging: Gemini 4 Neon (High).
99% of daily coding, editing, writing, docs: Gemini 4 Neon (Medium) — default to protect Pro quota.
Quota stretching: Use Orchestrator (planner + fast executor) for large repo reads or repetitive small edits.
Bulk filtering / scoring / classification: Never burn Neon reasoning tokens; delegate to decision-triage (gemini-decision-1, $0.00 output cost).
Parallel batch work (/swarm): Reserve strictly for independent, high-value batches after filtering to Top N winners. Never use /swarm on small everyday tasks.
5. Contract-First & Verification-First Execution
Contract-First (before implementation): For any >3-file change, multi-agent task, or automation pipeline, write down the minimal contract first:
Code: interfaces, types, schemas, API boundaries, and core invariants.
Ops / Content: output schema, required structure, tone/length bounds, and forbidden claims.
Verification-First (before editing): Lock at least one concrete verification check up front (test command, typecheck/lint, doctor health check, visual QA rubric, or source-verification checklist). Never "figure out how to test" after writing code.
Circuit Breaker: In any edit -> verify -> fix loop, cap consecutive failing attempts on the same root cause at 3 iterations. If still failing, stop looping, report the exact failure evidence and root-cause hypotheses, and ask for direction instead of burning quota.
6. 5-Layer Mechanical Enforcement & Agent-Friendly Architecture (Dune + pstack)

Enforce boundaries at the highest deterministic layer possible:

Codebase Structure (module boundaries, visibility, directory ownership)
Static Analysis (types, compiler checks, linters, CI gates)
Rules & Hooks (AGENTS.md + hooks.json deterministic gates)
Skills (on-demand procedural runbooks)
Prose Guidelines (soft conventions only)

Never rely on prose alone when Layers 1–3 can block violations mechanically. Follow Dune + pstack discipline:

Make the right path require fewer decisions than shortcuts.
Keep one explicit writer for any persisted state.
Prefer adding isolated new files for new features instead of stacking branches in shared root files.
Split large changes into small, independently verifiable steps/PRs (pstack).
Explicitly declare and review any architectural exception.
7. Pre-Flight Alignment & Cold-Eyes Review
Pre-Flight Alignment: Before touching >3 files, changing schemas/contracts, or running high-impact ops, ask 3–5 sharp boundary/edge-case questions to lock intent before executing.
Cold-Eyes Review: Before final delivery, run end-to-end self-verification, then perform one adversarial pass hunting specifically for bugs, silent failure modes, regressions, missing edge cases, and unverified claims.
8. Non-Negotiable Safety Red Lines
Draft-Only: Never auto-send real emails, DMs, or SMS messages, and never publish live production/external actions without an explicit human approval gate.
Branch Protection: Never push directly to main or master.
Zero Fabrication: Never invent external facts, metrics, URLs, or contact details; cite observed sources only.
