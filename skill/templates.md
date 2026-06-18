# Templates

Use these copy-ready formats for readiness reviews, incident plans, and operating documents.

## Launch Readiness Report

```markdown
# Solana Launch Readiness Report

Product:
Target cluster:
Launch date:
Release commit:
Reviewer:

## Decision

Status: green / yellow / red / unknown
Decision: go / conditional go / no-go

## Evidence Reviewed

- Repo:
- Program IDs:
- Frontend:
- IDL/client:
- Tests:
- Monitoring:
- Authority custody:

## Top Risks

| Priority | Risk | Evidence | Owner | Required action |
| --- | --- | --- | --- | --- |

## Gate Review

| Gate | Status | Evidence | Owner | Notes |
| --- | --- | --- | --- | --- |
| Program deployment | unknown | | | |
| Client config | unknown | | | |
| Tests | unknown | | | |
| Security review | unknown | | | |
| Authority custody | unknown | | | |
| Transaction UX | unknown | | | |
| RPC resilience | unknown | | | |
| Monitoring | unknown | | | |
| Incident plan | unknown | | | |
| Rollback | unknown | | | |

## Required Before Launch

- [ ] ...

## Watch During Launch

- ...
```

## Incident Runbook

```markdown
# Incident Runbook

Flow:
Severity:
Owner:
Escalation channel:

## Detection

Alert:
Dashboard:
Support signal:

## Immediate Checks

- [ ] Confirm cluster and program ID.
- [ ] Capture signatures/accounts/slots.
- [ ] Check explorer state.
- [ ] Check frontend deploy and recent config changes.
- [ ] Check RPC/provider status.
- [ ] Check indexer/worker lag.

## Mitigations

| Mitigation | When to use | Owner | Risk |
| --- | --- | --- | --- |

## Communications

Internal channel:
Public channel:
Next update cadence:

## Recovery Verification

- [ ] New transactions succeed.
- [ ] Existing pending signatures are reconciled.
- [ ] Chain state and UI state match.
- [ ] Alerts return to normal.
```

## Monitoring Spec

```markdown
# Monitoring Spec

Product:
Owner:

## SLOs

| User journey | SLO | Measurement |
| --- | --- | --- |

## Metrics

| Metric | Source | Labels | Alert |
| --- | --- | --- | --- |

## Alerts

| Alert | Severity | Trigger | Owner | Runbook |
| --- | --- | --- | --- | --- |

## Dashboards

- Launch overview:
- Transaction health:
- Worker/indexer health:
- Treasury/authority watch:
```

## Authority Inventory

```markdown
# Authority Inventory

Cluster:
Reviewed at:

| Asset | Current authority | Target authority | Custody | Risk | Action |
| --- | --- | --- | --- | --- | --- |
| Program upgrade | | | | | |
| Treasury | | | | | |
| Mint authority | | | | | |
| Freeze authority | | | | | |
| Metadata update | | | | | |
| Fee payer | | | | | |
| Crank signer | | | | | |
```
