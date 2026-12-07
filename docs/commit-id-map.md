# Commit ID map (co-author rewrite, 7 Dec 2026)

Commit messages were rewritten to add `Co-authored-by` lines for the team member who owned each part; the code
is unchanged. Older documents and evidence files (e.g. `gitCommit` in `evidence/*/results/*.json`) still name the old IDs.

| Old ID | New ID | Commit |
|---|---|---|
| `f2829ae` | `a677e51` | docs: Phase 1 agreement and setup for the M3 prototype |
| `557cc04` | `52cb586` | chore: enforce LF line endings for container scripts |
| `aa84f25` | `9fc1fac` | core: implement Core Backend structure, database and basic APIs (Phase 2, Member 1) |
| `14759ab` | `c1d4518` | runner: implement Runner Worker, Test Sandbox image and RabbitMQ topology (Phase 2, Member 2) |
| `3fe7519` | `190dc93` | ai: implement AI Assistance Service (Phase 2, Member 3) |
| `776425f` | `0e8ace4` | web-ui: implement React + TypeScript Web UI (Phase 2, Member 4) |
| `778fc09` | `b0629a3` | chore: stop tracking TypeScript build info |
| `d9b203e` | `93bcdb2` | test: test plan, QAS experiment harness and E2E integration test (Phase 3, Member 5) |
| `28d0a93` | `97884f8` | docs: correct QAS-3 case count (13 attacks + control) |
| `6ee4cd2` | `a7aca82` | merge feature/core-api into integration/phase4 |
| `e1d59b8` | `3ea73bc` | merge feature/runner-worker into integration/phase4 |
| `e389dae` | `53a9947` | merge feature/ai-service into integration/phase4 |
| `0ea4f88` | `e53cd3f` | merge feature/web-ui into integration/phase4 |
| `ebfc334` | `b55a9a3` | merge feature/testing-evidence into integration/phase4 |
| `0e9a03a` | `fca160e` | integration: connect backend to RabbitMQ, conformance review, erosion checks (Phase 4) |
| `d7754c9` | `a1ba181` | integration: first docker compose run - all containers up, E2E 7/7 green (Phase 4) |
| `05daee4` | `9c26e7b` | evidence: QAS-3 security result on Docker (MET 15/15); drop local-SQLite QAS-7 smoke result |
| `46a136e` | `6074986` | evidence: Phase 5 quality-attribute results; fix connection-pool deadlock found by QAS-1 |
| `7daa28a` | `4ca99d3` | docs: Milestone 3 document, ADR-009..ADR-018, updated README |
| `7e45be2` | `caeb8c6` | web-ui: "Aurora" redesign - sidebar workspace, docked AI composer, light/dark themes |
| `33de95a` | `4e61a6d` | web-ui README: test count 16 |
| `3dc41ac` | `8defc3d` | docs: team demo guide (PDF) and M3 member names/IDs |
| `c409213` | `5d011f0` | docs: M3 team name |
| `a50aba4` | `604d44d` | docs: M3 'Prepared by' line on every section |
| `5356ddd` | `b136cf9` | docs: M3 rebalance sections - Nada leads 1.3 tactics and 2.4 QAS-2 |
| `fa86210` | `10d9841` | web-ui: nginx re-resolves core-backend via Docker DNS |
| `674e7eb` | `1850295` | docs: M4 technical debt and prioritized next improvements (Member 1) |
| `2b76d1d` | `6e86a2f` | docs: M4 utility tree (Member 2) and risks/non-risks (Member 3), corrected against the code |
