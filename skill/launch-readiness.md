# Launch Readiness

Use this file for Solana mainnet, devnet, testnet, beta, or public release reviews.

## Readiness Review Flow

1. Identify the launch surface.
2. Inventory assets and authority.
3. Verify release gates.
4. Check transaction and data paths.
5. Check monitoring and incident readiness.
6. Produce a go/no-go decision with blockers and owners.

## Launch Surface Inventory

Collect:

- product name and launch goal
- target cluster and date
- program IDs, deployed commit, IDL hash, and explorer links
- frontend URL, deployment provider, and environment variables
- off-chain services: indexers, cranks, workers, APIs, queues, webhooks
- critical wallets: deployer, upgrade authority, treasury, fee payer, crank signer
- protocols touched: Jupiter, Metaplex, Orca, Raydium, Meteora, Pyth, Switchboard, Squads, Helius, or others
- expected traffic, expected transaction volume, and peak event assumptions

## Go/No-Go Gates

Mark every item as `pass`, `fail`, `unknown`, or `not applicable`.

| Gate | Pass condition |
| --- | --- |
| Code freeze | Release commit is tagged or otherwise pinned. |
| Program deployment | Program ID, buffer state, IDL, and upgrade authority are known. |
| Client compatibility | Frontend points to the intended program IDs and cluster. |
| Tests | Unit, integration, and transaction-path tests pass for the release commit. |
| Security review | Critical findings are fixed or explicitly accepted by the accountable owner. |
| Authority custody | Upgrade and treasury authorities are not controlled by a single unmanaged hot key. |
| RPC resilience | App has rate-limit handling, failover, and clear degraded-mode behavior. |
| Transaction UX | Users get durable pending state, explorer links, retry guidance, and final reconciliation. |
| Monitoring | Alerts cover transaction failures, RPC failures, worker lag, and treasury movements. |
| Incident plan | On-call owner, comms channel, rollback plan, and escalation path are defined. |
| Data recovery | Indexers can replay from a known slot; critical off-chain state can be reconstructed. |
| User support | Known failure messages and support macros exist. |

## Risk Scoring

Use this simple score when the user needs prioritization:

- `P0`: could lose user funds, mint wrong assets, leak authority, or permanently break protocol state
- `P1`: launch-blocking reliability, transaction, monitoring, or support issue
- `P2`: degraded UX, missing automation, incomplete docs, or manual operational toil
- `P3`: polish or follow-up improvement

Default readiness status:

- `green`: no P0/P1 risks and all critical gates pass
- `yellow`: no known P0 risks, but one or more P1/P2 gates are unresolved or unknown
- `red`: P0 risk, unowned upgrade authority, untested main transaction path, or no incident owner
- `unknown`: evidence is insufficient to decide

## Solana-Specific Launch Checks

### Programs

- Confirm deployed program IDs match code and frontend config.
- Confirm upgrade authority location and signer policy.
- Confirm IDL or generated clients match deployed program.
- Confirm account sizes, rent assumptions, token extension behavior, and PDA derivations.
- Run tests against local validator, LiteSVM, Mollusk, or devnet as appropriate.
- Confirm migrations and initialization scripts are idempotent or guarded.

### Frontend and Wallet UX

- Confirm wallet adapter or framework-kit setup handles disconnects and account changes.
- Confirm transaction simulation errors map to user-readable messages.
- Confirm pending signatures persist across refreshes.
- Confirm explorer links use the correct cluster.
- Confirm app reconciles final state from chain, not only local optimistic state.

### Off-Chain Services

- Confirm cranks, keepers, indexers, queue workers, and webhooks have owners.
- Confirm replay strategy from a known slot or cursor.
- Confirm API rate limits, retries, backoff, and dead-letter handling.
- Confirm observability covers both liveness and correctness.

### Release and Rollback

- Confirm rollback target and what cannot be rolled back.
- Confirm feature flags for risky flows where possible.
- Confirm pause/freeze/disable options are tested if the protocol supports them.
- Confirm user communications are drafted for launch delay, degraded RPC, and incident states.

## Output Template

```markdown
## Launch Readiness: STATUS

Target: CLUSTER / DATE
Release commit:
Program IDs:
Frontend:

### Decision
Go / No-go / Conditional go

### Top Risks
1. [P0/P1/P2] Risk - evidence - owner - next action

### Gate Table
| Gate | Status | Evidence | Owner | Next action |
| --- | --- | --- | --- | --- |

### Required Before Launch
- ...

### Post-Launch Watchlist
- ...
```
