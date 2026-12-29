Not frozen (the owner lifted the feature freeze on 2026-12-23): ThrottleIQ is in production, so new features that users ask for are in scope, alongside security, bug, store/GTM and growth work. (`~/Everything/dev/products/extras/decision.md`, Archive.)

Agent rules (read before any change):
- No deploy without an explicit "OK to deploy X" from the owner in the same session; never run a bare `firebase deploy` (always `--only <target>`).
- Wait for CI to finish green on a PR before merging it.
- Never merge `mayabi` into `main` (and no cherry-picks from it without asking).
- Never upload a build to Play that the owner hasn't installed on his own phone first.

# ThrottleIQ agent pointers

- Start with `CLAUDE.md` (project rules) and `.agents/rules/`.
- Project state, open issues, todos: `DOCS/Handoff for agents and Todos/HANDOFF_Document.md`.
- Quality gate: `scripts/check.sh`, once per change set. Zero failures required.
- Review rules: `CODING_STANDARDS.md`.
- Outside contributors' agents: take one issue (label `agent-friendly`), follow `CONTRIBUTING.md`, never deploy or touch the production Firebase project.
