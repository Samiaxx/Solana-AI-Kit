---
name: solana-launchops
description: Production readiness, launch operations, incident response, monitoring, key governance, and post-launch hardening for Solana products. Extends solana-dev-skill and protocol-specific skills by covering the operational gap between built code and reliable mainnet usage.
user-invocable: true
---

# Solana LaunchOps Skill

> Extends: solana-dev-skill for core Solana program, client, testing, and security guidance.

Use this skill when the user asks about shipping, launching, operating, monitoring, incident handling, release readiness, mainnet deployment, production hardening, key custody, upgrade authority, treasury controls, RPC reliability, transaction landing, or post-launch reviews for a Solana product.

## What This Skill Is For

### Mainnet Launch Readiness

- Decide whether a Solana product is ready for devnet, testnet, mainnet beta, or a public launch.
- Produce go/no-go release gates with evidence, owners, and blockers.
- Check deployments, program IDs, IDLs, frontends, indexing, transaction UX, monitoring, and rollback plans.

### Transaction Operations

- Improve transaction landing, confirmation UX, retry behavior, simulation, priority fee handling, blockhash refresh, durable nonce usage, and RPC failover.
- Diagnose issues where transactions are signed, dropped, duplicated, landed but hidden by the UI, or confirmed slower than expected.

### Key Governance

- Plan custody for deployer keys, upgrade authorities, treasury wallets, crank keepers, webhook secrets, API keys, and CI/CD credentials.
- Move high-risk authorities into multisig or timelocked governance where appropriate.
- Build secret rotation and emergency freeze/disable procedures.

### Observability

- Design metrics, logs, alerts, dashboards, webhook monitors, indexer health checks, and SLOs.
- Track RPC error rates, transaction confirmation latency, failed instructions, account invariants, treasury movements, and off-chain worker lag.

### Incident Response

- Triage production incidents involving stuck transactions, compromised keys, broken indexers, exploit reports, failed mints, oracle issues, degraded RPC, or incorrect balances.
- Create communication plans, mitigation steps, evidence logs, and postmortems.

### Post-Launch Hardening

- Run first 24-hour, 7-day, and 30-day review loops.
- Convert launch learnings into tests, alerts, product fixes, documentation, and authority changes.

## Default Stack Decisions

These defaults are operational preferences, not hard dependencies:

1. Program and client implementation: delegate to solana-dev-skill.
2. Multisig and treasury control: prefer Squads or an equivalent audited multisig for production authority custody.
3. RPC: use at least two providers or endpoints for public apps with meaningful user value at risk.
4. Transaction UX: simulate before send, refresh blockhashes, expose explorer links, persist pending signatures, and reconcile status from chain.
5. Monitoring: track both on-chain outcomes and off-chain worker/indexer health.
6. Release gates: require named owners, evidence links, rollback paths, and explicit unknowns.
7. Mainnet actions: require explicit user confirmation of cluster, program ID, signer, and intended effect.

## Operating Procedure

### 1. Classify the Work

| User asks about | Primary files |
| --- | --- |
| "Are we ready to launch?" | [launch-readiness.md](launch-readiness.md), [templates.md](templates.md) |
| Failed, pending, slow, or dropped transactions | [transaction-ops.md](transaction-ops.md), [observability.md](observability.md) |
| Upgrade authority, treasury, multisig, deploy keys | [key-governance.md](key-governance.md), [templates.md](templates.md) |
| Logs, metrics, dashboards, alerts, SLOs | [observability.md](observability.md), [templates.md](templates.md) |
| Active production incident | [incident-response.md](incident-response.md), [transaction-ops.md](transaction-ops.md) if transaction-related |
| First week after launch | [post-launch.md](post-launch.md), [observability.md](observability.md) |
| Need a checklist or report | [templates.md](templates.md) |
| Need references | [resources.md](resources.md) |

### 2. Gather Evidence First

Ask for or inspect:

- repo, branch, commit, deployed frontend URL, and deployment provider
- cluster, program IDs, IDLs, upgrade authorities, and explorer links
- transaction signatures, wallet addresses, and affected accounts
- RPC/provider setup, priority fee strategy, and retry logic
- monitoring dashboards, logs, alert channels, and runbooks
- multisig owners, quorum, treasury wallet, and deployer key handling
- launch date, expected traffic, risk appetite, and rollback constraints

If evidence is unavailable, mark the item `unknown` instead of guessing.

### 3. Produce an Operator-Useful Output

Default output shape:

- status: `green`, `yellow`, `red`, or `unknown`
- top risks, ordered by launch impact
- evidence inspected
- recommended actions with owner and priority
- mainnet safety notes
- tests or monitors to add
- exact files changed, if implementation work was performed

### 4. Delegate When Needed

Use this skill for operations and launch lifecycle. Delegate deep implementation to the best available skill:

- Anchor, Pinocchio, Solana Kit, LiteSVM, Mollusk, Surfpool: solana-dev-skill
- protocol behavior: Jupiter, Orca, Raydium, Meteora, Metaplex, Helius, Pyth, Switchboard, or other protocol skill
- formal audit and exploit analysis: security/auditor skills
- GTM and user messaging: Colosseum or startup/GTM skills
- Vercel deployments, env vars, observability, cron, queues: Vercel skills

## Progressive Disclosure

Read only what the task requires:

- [launch-readiness.md](launch-readiness.md) - release gates, go/no-go, production checklist
- [transaction-ops.md](transaction-ops.md) - RPC, transaction landing, confirmation, retries
- [key-governance.md](key-governance.md) - authorities, multisig, secrets, treasury safety
- [observability.md](observability.md) - metrics, logs, dashboards, alerts, SLOs
- [incident-response.md](incident-response.md) - incident command, triage, comms, mitigations, postmortems
- [post-launch.md](post-launch.md) - first 24h/7d/30d hardening
- [templates.md](templates.md) - checklists, reports, runbooks
- [resources.md](resources.md) - official and ecosystem references

## Commands

| Command | Purpose |
| --- | --- |
| `/launch-readiness` | Run a structured readiness review with go/no-go status |
| `/incident-triage` | Triage an active Solana production incident |

## Agents

| Agent | Purpose |
| --- | --- |
| `launch-ops-lead` | Coordinates launch readiness, owners, gates, and handoff |
| `incident-commander` | Coordinates incident triage, timeline, mitigations, and comms |

## Safety Rules

- Never recommend sending mainnet transactions without explicit confirmation.
- Never ask users to paste private keys, seed phrases, or unmasked production secrets.
- Never declare a launch ready when critical evidence is missing; use `unknown` or `yellow`.
- Never hide security or custody risk behind optimistic wording.
- Prefer reversible mitigations during incidents before irreversible migrations or authority changes.
