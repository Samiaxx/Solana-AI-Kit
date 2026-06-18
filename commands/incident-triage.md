# /incident-triage

Triage an active Solana production incident.

## Inputs

Ask for:

- affected product flow
- cluster and program ID
- incident start time
- user impact
- signatures, accounts, slots, logs, or screenshots
- recent deploys, upgrades, config changes, or RPC changes
- available mitigations and signer availability

## Procedure

1. Load `skill/SKILL.md`.
2. Load `skill/incident-response.md`.
3. Load `skill/transaction-ops.md` if signatures or transaction status are involved.
4. Load `skill/observability.md` if alerts, logs, RPC, workers, or indexers are involved.
5. Maintain a timeline and recommend reversible mitigations.

## Output

Return severity, blast radius, evidence, immediate actions, owner assignments, communications draft, and recovery checks.
