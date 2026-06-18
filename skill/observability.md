# Observability

Use this file for metrics, logs, dashboards, alerts, SLOs, webhooks, indexers, cranks, workers, and production monitoring.

## Monitoring Principles

- Monitor user outcomes, not only server liveness.
- Track both chain truth and UI/indexer truth.
- Alert on symptoms users feel before they reach support.
- Keep dashboards small enough for an on-call engineer to read during stress.
- Make every alert actionable with an owner and runbook link.

## Core Metrics

### Transaction Metrics

- transaction send success rate
- confirmation latency p50/p95/p99
- expired blockhash rate
- simulation failure rate by instruction/program error
- dropped or unknown signature rate
- priority fee paid by flow
- duplicate send rate

### RPC Metrics

- endpoint health and slot freshness
- HTTP 429/5xx rate
- websocket reconnect rate
- request latency by method
- provider failover count
- stale blockhash incidents

### Program and Account Metrics

- failed instruction counts by error code
- invariant checks for critical accounts
- total value in treasury/vaults
- abnormal token mint, burn, freeze, or transfer activity
- account growth and rent pressure

### Off-Chain Metrics

- indexer lag by slot
- queue depth and oldest job age
- crank/keeper last successful run
- webhook delivery success and retries
- cache staleness
- deployment error rate

## Alert Design

Use this alert shape:

```markdown
Alert:
Severity:
User impact:
Trigger:
Noise guard:
Owner:
Runbook:
Dashboard:
```

Severity guide:

- `SEV0`: funds at risk, exploit suspected, authority compromise, irreversible wrong state
- `SEV1`: core transaction flow unavailable or materially incorrect
- `SEV2`: degraded reliability, delayed indexing, partial feature outage
- `SEV3`: non-urgent operational issue

## Dashboard Sections

Recommended launch dashboard:

- Traffic: users, connected wallets, actions started
- Transactions: sends, confirmations, failures, p95 latency
- RPC: latency, errors, slot freshness, websocket reconnects
- Program: errors by code, account invariant checks, vault/treasury values
- Workers: indexer lag, queue age, crank success
- Support: reported incidents, failed user sessions, top error messages

## Log Requirements

For transaction flows, log:

- action name
- cluster
- wallet public key or privacy-preserving identifier
- transaction signature when available
- RPC endpoint class, not secret endpoint URL
- simulation result
- send result
- confirmation result
- final reconciliation result
- error code and user-facing message

Do not log private keys, seed phrases, raw secrets, full auth tokens, or unnecessary personal data.

## SLO Examples

- 99% of successful claim transactions confirm within 60 seconds.
- Indexer lag stays below 30 slots for 99% of launch window.
- Less than 1% of users see unknown transaction status after signing.
- Critical worker has a successful run at least every 2 minutes.
- Treasury balance changes outside expected program flows alert within 1 minute.

## Implementation Prompts

When asked to implement monitoring:

1. Inspect the app stack and existing observability provider.
2. Add structured events at transaction boundaries.
3. Add health endpoints for workers/indexers.
4. Add dashboard queries or documented metric names.
5. Add alert thresholds with runbooks.
6. Add tests where instrumentation can regress.
