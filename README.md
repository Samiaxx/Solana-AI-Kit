# Solana LaunchOps Skill

Production readiness, launch operations, incident response, and post-launch hardening for Solana teams using Claude Code, Codex, and other skill-aware coding agents.

> Extends: [solana-dev-skill](https://github.com/solana-foundation/solana-dev-skill) for core Solana development, testing, and security patterns.

## Problem

Solana builders have strong skills for writing programs, frontends, DeFi integrations, and audits. Teams still lose time and money in the messy handoff from "it works locally" to "users can safely rely on it":

- missing release gates before mainnet launch
- unsafe key, upgrade authority, and multisig practices
- brittle RPC and transaction landing paths
- weak observability for indexers, cranks, queues, and wallets
- unclear incident roles when swaps, mints, deposits, or claims fail
- no post-launch review loop after real user behavior appears

This skill turns an agent into a launch operator for Solana products. It helps founders and engineers ship with a concrete readiness checklist, evidence-based go/no-go gates, rollback plans, incident runbooks, and monitoring tasks.

## What It Does

The skill routes agent context progressively, so only the relevant launch material is loaded:

| File | Use it for |
| --- | --- |
| [skill/SKILL.md](skill/SKILL.md) | Entry point and routing |
| [skill/launch-readiness.md](skill/launch-readiness.md) | Mainnet readiness reviews and release gates |
| [skill/transaction-ops.md](skill/transaction-ops.md) | RPC, priority fees, retries, durable UX, and transaction landing |
| [skill/key-governance.md](skill/key-governance.md) | Upgrade authority, treasury, multisig, env vars, and secret rotation |
| [skill/observability.md](skill/observability.md) | Metrics, logs, alerts, indexers, webhooks, and SLOs |
| [skill/incident-response.md](skill/incident-response.md) | Triage, comms, mitigations, and postmortems |
| [skill/post-launch.md](skill/post-launch.md) | First 24h/7d/30d hardening loops |
| [skill/templates.md](skill/templates.md) | Copy-ready checklists, runbooks, and report skeletons |
| [skill/resources.md](skill/resources.md) | Curated references to pair with this skill |

Optional workflow surfaces:

- [agents/launch-ops-lead.md](agents/launch-ops-lead.md) for release coordination
- [agents/incident-commander.md](agents/incident-commander.md) for active incidents
- [commands/launch-readiness.md](commands/launch-readiness.md) for a readiness review
- [commands/incident-triage.md](commands/incident-triage.md) for production triage
- [rules/production-safety.md](rules/production-safety.md) for safety defaults

## Installation

### Recommended

```bash
git clone https://github.com/Samiaxx/Solana-AI-Kit
cd Solana-AI-Kit
./install-custom.sh
```

### Non-interactive

```bash
./install.sh --project
```

Install targets:

- skill: `~/.claude/skills/solana-launchops` or `./.claude/skills/solana-launchops`
- optional agents: `~/.claude/agents/` or `./.claude/agents/`
- optional commands: `~/.claude/commands/` or `./.claude/commands/`
- optional rules: `~/.claude/rules/solana-launchops/` or `./.claude/rules/solana-launchops/`

## Usage Examples

```text
Use solana-launchops to review whether our Anchor program and Next.js app are ready for mainnet.
```

```text
Create an incident runbook for failed Jupiter swaps where transactions land but the UI shows pending.
```

```text
Design monitoring for our token claim app: RPC errors, transaction confirmation latency, claim failures, and treasury drains.
```

```text
Build a release checklist for moving upgrade authority into Squads before launch.
```

## Fit With Solana AI Kit

This is an addon skill. It does not replace protocol-specific skills. It routes to them when implementation details matter:

- Solana Foundation skill for core SDK, Anchor, Pinocchio, testing, and security
- Helius or RPC skills for streaming, DAS, webhooks, and transaction infrastructure
- Jupiter, Orca, Raydium, Meteora, Metaplex, or other protocol skills for integration-specific behavior
- Trail of Bits or auditor skills for deep security review
- Colosseum or GTM skills for launch messaging and user feedback loops

## Validation

Run:

```bash
npm test
```

The validator checks required files, frontmatter, internal links, and installer presence.

## Submission Checklist

- [x] Solves a recurring builder problem: production readiness and operations
- [x] Cross-domain: programs, frontends, RPC, custody, monitoring, support, and incident response
- [x] Progressive skill loading through `skill/SKILL.md`
- [x] Focused `.md` skill files instead of one large context dump
- [x] Optional `agents/`, `commands/`, and `rules/`
- [x] Working install path for skill plus optional surfaces
- [x] MIT licensed
- [x] Local validator
- [x] Public GitHub repo URL added after publishing
- [ ] Listing questionnaire submitted

## Repository Structure

```text
solana-launchops-skill/
├── README.md
├── LICENSE
├── CLAUDE.md
├── install.sh
├── install-custom.sh
├── package.json
├── package-lock.json
├── SECURITY.md
├── SUBMISSION.md
├── scripts/
│   └── validate-skill.js
├── skill/
│   ├── SKILL.md
│   ├── launch-readiness.md
│   ├── transaction-ops.md
│   ├── key-governance.md
│   ├── observability.md
│   ├── incident-response.md
│   ├── post-launch.md
│   ├── templates.md
│   └── resources.md
├── agents/
│   ├── launch-ops-lead.md
│   └── incident-commander.md
├── commands/
│   ├── launch-readiness.md
│   └── incident-triage.md
└── rules/
    └── production-safety.md
```

## License

MIT.
