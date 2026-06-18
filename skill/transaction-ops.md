# Transaction Operations

Use this file for transaction landing, confirmation, RPC, retries, fee-payer, simulation, and user experience issues.

## Common Failure Modes

| Symptom | Likely causes | First checks |
| --- | --- | --- |
| User signed but no signature appears | wallet rejected, client swallowed error, RPC send failed | browser logs, wallet event, send response |
| Signature exists but never confirms | expired blockhash, low priority fee, dropped by RPC, account contention | explorer, getSignatureStatuses, logs |
| Transaction lands but UI remains pending | indexer lag, stale cache, wrong cluster, missing reconciliation | explorer state, indexer cursor, cache invalidation |
| Simulation passes but send fails | account changed, blockhash expired, compute budget mismatch | logs, blockhash age, compute units |
| Many duplicate transactions | retry loop not idempotent, no pending signature persistence | client retry code, local storage |
| Users see wrong balances | stale token account fetch, decimals mismatch, indexer lag | on-chain account data, token metadata |

## Transaction Path Checklist

- Build transaction with explicit cluster, program IDs, and expected accounts.
- Simulate before send unless the wallet/provider flow makes it impractical.
- Add compute budget and priority fee strategy for congested flows.
- Refresh blockhash or rebuild transaction before retry.
- Persist pending signatures locally and reconcile on page load.
- Show explorer link immediately after signature is available.
- Poll or subscribe until final state is observed, not only until signature is confirmed.
- Make retries idempotent with client-side guards or protocol-level uniqueness where possible.
- Use clear user messages for rejected signature, expired blockhash, insufficient funds, slippage, account in use, and program errors.

## RPC and Provider Resilience

For meaningful production apps:

- Separate read and write paths when useful.
- Use provider-specific endpoints intentionally; do not rely on anonymous public RPC.
- Implement bounded retries with jitter.
- Fail over only when safe; avoid double-sending non-idempotent transactions.
- Record endpoint, send time, signature, confirmation time, and error code.
- Monitor 429s, 5xx responses, websocket disconnects, and stale slots.
- Keep a manual fallback plan for launch windows.

## Priority Fees and Compute

- Use recent fee data from a trusted provider or local observations.
- Add compute budget instructions before program instructions.
- Track compute consumed in tests and simulations.
- Set fees per flow risk: cheap low-value actions can fail fast; mints, claims, and liquidations may need stronger landing guarantees.
- Avoid unbounded user-paid fee escalation.

## Debug Procedure

1. Capture signature, cluster, wallet, timestamp, UI action, and expected outcome.
2. Check explorer and `getSignatureStatuses`.
3. Fetch transaction logs if confirmed or failed.
4. Compare chain state to UI/indexer state.
5. Inspect client retry, blockhash refresh, and pending-state code.
6. Inspect RPC status, rate limits, websocket health, and provider logs.
7. Classify as wallet, client, RPC, runtime, program, indexer, or UX issue.
8. Add a regression test or monitor.

## Implementation Notes

When editing code:

- Prefer existing Solana SDK patterns in the project.
- Do not mix `@solana/web3.js` and `@solana/kit` types casually; use explicit boundary helpers.
- Keep transaction construction pure where possible so retry can rebuild cleanly.
- Store enough metadata to reconcile after refresh: signature, cluster, action, wallet, createdAt, and expected account.
- Avoid automatic infinite retry loops.

## Deliverable Template

```markdown
## Transaction Ops Review

Flow:
Status:

### Findings
1. [P1] ...

### Evidence
- Signature:
- Logs:
- RPC endpoint class:

### Fixes
- Client:
- RPC:
- Program:
- Monitoring:

### Regression Tests
- ...
```
