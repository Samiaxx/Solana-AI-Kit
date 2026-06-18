# Submission Notes

## Skill Name

Solana LaunchOps Skill

## Repository / PR Link

Add the public GitHub repository or PR URL here after publishing.

## What Problem Does It Solve?

Solana teams often have help writing programs and integrations, but much less help crossing the production boundary: launch readiness, authority custody, RPC reliability, transaction landing, monitoring, incident response, and post-launch hardening.

This skill gives agents an operational playbook for that gap. It helps teams decide whether they are ready to launch, identify blockers, prepare monitoring and runbooks, respond to incidents, and turn launch lessons into durable fixes.

## Who Is It For?

- founders preparing a public launch
- engineers deploying Solana programs or transaction-heavy apps
- protocol teams coordinating upgrades, mints, claims, swaps, or liquidity launches
- devrel and support teams triaging user transaction issues
- security-minded teams moving from audit findings into production controls

## Why Is It Novel?

Most Solana skills are organized around building: SDKs, protocols, testing, audits, games, DeFi, NFTs, or infra APIs. This skill is organized around operating a real product after users and value are involved. It combines Solana-specific transaction behavior, key governance, release management, monitoring, and incident command in one progressive skill.

## What Is Included?

- Progressive `skill/SKILL.md` router
- Focused references for launch readiness, transactions, governance, observability, incidents, and post-launch hardening
- Copy-ready templates for readiness reports, incident runbooks, monitoring specs, and authority inventories
- Optional agents for launch operations and incident command
- Optional commands for readiness and incident triage workflows
- Production safety rules
- Safe install scripts
- Node-based validator
- MIT license

## How Is It Production-Oriented?

- Requires evidence and marks missing evidence as `unknown`
- Uses severity and launch-risk scoring
- Includes mainnet safety rules and secret-handling rules
- Encourages multisig and authority custody review
- Covers on-chain and off-chain observability
- Produces operator-useful outputs with owners and next actions
- Delegates protocol-specific implementation to existing ecosystem skills

## Validation

```bash
npm test
```

Current result: passes.
