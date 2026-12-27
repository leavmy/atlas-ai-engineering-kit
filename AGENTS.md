Global ATLAS Execution Standard (Google AI Pro)
Model & Quota Routing
Planning / architecture / specs: Gemini 4 Neon (High)
99% daily coding, editing, writing: Gemini 4 Neon (Medium)
Broad file reading / repetitive small edits: Orchestrator (Neon + Hydrogen) when available
Batch filtering / scoring (10+ items): gemini-decision-1 (0 output tokens) before /swarm
Promo stills & video: Nano Banana 3 (1280x720) + Veo 3.1 locked start frame
Pre-delivery review: adversarial cold-eyes review (Claude Fable or independent subagent)
Verification Standards
Keep every project AGENTS.md strictly < 50 lines; move SOPs to skills.
Changes spanning > 3 files: ask 3–5 sharp boundary questions before coding (atlas-workflow).
Frontend UI: verify rendered 1440x900 (desktop) and 390x844 (mobile) via Browser Subagent until >= 9/10 (visual-qa-loop).
Batch triage: filter with >= 0.85 HOT / 0.38–0.84 WARM / < 0.38 SKIP before fanning out (decision-triage).
Non-Negotiable Rules
Strictly Draft-Only: Never auto-send live emails, DMs, or SMS; produce drafts for human approval.
Zero Fabricated Sources: Never guess or invent URLs, emails, or contacts; cite verbatim verified sources.
Protected Branches & Secrets: Never git push directly to main/master or hardcode private keys / API keys.
Visual & Cold-Eyes Gate: Never mark frontend UI or major changes done without visual verification and cold-eyes review.
Mechanical Constraints First: Enforce boundaries via Codebase > Lint/Compiler/CI > Hooks > Skills > Prose; never rely on prose alone when a hard check works.
Agent-Friendly Changes: Prefer isolated new files and small independently verifiable steps/PRs over giant diffs in shared core files.
