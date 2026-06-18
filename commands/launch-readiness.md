# /launch-readiness

Run a structured Solana launch readiness review.

## Inputs

Ask for or inspect:

- repo and release commit
- target cluster and launch date
- program IDs and IDL/client generation
- frontend URL and deployment target
- transaction flows in scope
- authority custody and treasury wallets
- monitoring/alerting setup
- incident owner and rollback plan

## Procedure

1. Load `skill/SKILL.md`.
2. Load `skill/launch-readiness.md`.
3. Load `skill/key-governance.md`, `skill/transaction-ops.md`, or `skill/observability.md` only if those areas are in scope or weak.
4. Produce a gate table and go/no-go decision.

## Output

Use the launch readiness report template from `skill/templates.md`.
