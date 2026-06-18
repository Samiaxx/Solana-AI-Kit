# Post-Launch Hardening

Use this file after a launch, migration, mint, token claim, protocol upgrade, or major traffic event.

## First 24 Hours

Focus on operational truth:

- Review every alert and support ticket.
- Compare started actions, signed transactions, landed transactions, and final state changes.
- Check p95/p99 confirmation latency.
- Check unknown or pending transaction count.
- Check indexer lag and replay ability.
- Check treasury, vault, mint, and authority changes.
- Verify frontend cache and analytics match chain state.
- Confirm no emergency keys or deployer keys were left in risky places.

## First 7 Days

Convert launch toil into systems:

- Add regression tests for every launch incident or near miss.
- Tune alerts to reduce noise without hiding impact.
- Add support macros for top user errors.
- Move manual cranks or scripts into documented workflows.
- Review RPC cost, rate limits, and endpoint separation.
- Confirm multisig owners can still execute routine actions.
- Review failed transactions by program error and wallet type.

## First 30 Days

Harden for scale:

- Run a tabletop incident drill.
- Review authority custody and remove temporary permissions.
- Audit dependencies and deployment permissions.
- Reassess SLOs against real usage.
- Add replay and disaster recovery drills for indexers.
- Document recurring operational tasks.
- Schedule security review or formal audit if TVL or user impact increased.

## Launch Retrospective Template

```markdown
# Launch Retrospective

Launch:
Date:
Cluster:

## Outcome

## Metrics
- Users:
- Transactions:
- Failure rate:
- Confirmation p95:
- Support tickets:

## What Surprised Us

## Top User Pain

## Operational Debt

## Actions
| Action | Owner | Priority | Due |
| --- | --- | --- | --- |
```

## Product Feedback Loop

Operational issues often reveal product issues:

- If users retry repeatedly, improve transaction state and messaging.
- If support asks for signatures, expose copyable explorer links.
- If users misunderstand fees/slippage, improve pre-sign explanations.
- If indexer lag breaks trust, show chain-confirmed state separately from indexed analytics.
- If launch ops require one founder's laptop, automate or document the workflow.
