# Project context — game-gatologica-mobile

Original color-region cat puzzle, Godot 4.7.2 / GDScript, easy/medium/hard 6/9/12 boards, unique deductive solutions and persistent reserve bank.

Read the README, project.godot, existing tests, workflows and applicable architecture/licensing documents for current contracts. Preserve mechanics and localization. Canonical [individual roadmap](https://github.com/pitinga/pitinga-development/blob/main/docs/MOBILE-GAMES-ROADMAP.md); follow the corresponding MGS task without exposing private plans or declaring completion without evidence.

Preserve Godot 4.7.2 CI baseline, independent uniqueness/deduction validation, reserve/background worker and save integrity. Tests: test_puzzles.gd and test_ui.gd. No billing or ads integration asserted.

Visual evidence: docs/screenshots/ with real captures and source SHA. AI Project Review manually dispatches the private review in game-mobile-builds, using PRIVATE_REVIEW_DISPATCH_TOKEN or starting the private workflow directly. Physical device QA and publication are separate gates.

## Handoff — first Copilot review (2026-12-07 UTC)

First static and visual review completed; [private report](https://github.com/pitinga/game-mobile-builds/blob/main/docs/ai-reviews/game-gatologica-mobile/latest.md). Findings are candidates for validation, not runtime reproduction or release approval. Keep detailed security findings and reports private. P0 remains the latest stable Godot baseline (currently 4.7.2), including engine, export templates and CI.

- P0: validate save payload types/schema and fault-inject atomic save/load failures; surface actionable save errors without losing progress.
- P1: expand win, hint, waiting/reserve, corrupted-save and lifecycle coverage; retain independent puzzle uniqueness and deductive oracle.
- P2: verify color-region accessibility and physical touch ergonomics.

Before implementation: map the work to the existing private MGS backlog, reproduce findings, preserve product contracts, add regression evidence and refresh affected screenshots. Do not activate monetization or publish builds. Follow-up review only after tested changes; physical Android QA remains a separate gate. No issue acceptance is implied.
