# Key Governance

Use this file for production authorities, treasury wallets, deployers, API keys, CI secrets, multisig, rotations, and emergency controls.

## Assets to Inventory

- Program upgrade authority
- Buffer authority
- IDL authority if applicable
- Treasury wallet and fee recipients
- Token mint authority, freeze authority, transfer hook authorities, metadata update authority
- Crank, keeper, relayer, webhook, and fee-payer keys
- RPC, indexer, analytics, and deployment API keys
- CI/CD secrets and environment variables
- DNS, deployment project, package publishing, and social account access

## Production Defaults

- Move upgrade and treasury authority out of single hot wallets before public launch.
- Prefer a multisig with named owners, quorum, hardware-backed signers, and documented recovery.
- Separate deploy authority from treasury authority.
- Separate production RPC/API keys from development keys.
- Rotate any secret that has been pasted into chat, committed to git, shared in screenshots, or exposed to logs.
- Keep emergency actions documented before launch: pause, freeze, disable frontend, rotate key, revoke token authority, upgrade program, or announce degraded mode.

## Multisig Checklist

- Owners are named humans or institutional signers.
- Quorum matches risk level and response-time needs.
- At least one owner is not the deployer.
- Hardware wallets or secure custody are used where practical.
- Emergency quorum and normal quorum tradeoffs are explicit.
- Proposal process is rehearsed before launch.
- Program upgrade authority transfer is verified on-chain.
- Treasury movement alerts are active.

## Secret Handling Rules

- Never ask for private keys, seed phrases, or unmasked secrets.
- Accept only secret names, paths, or masked examples.
- Prefer local `.env.example` documentation without values.
- Check git history if a secret may have been committed.
- Rotate first, investigate second when exposure is plausible.
- Do not print secrets in logs, tests, screenshots, or generated reports.

## Authority Transfer Plan

Use this shape when helping a team move authority:

```markdown
## Authority Transfer Plan

Asset:
Current authority:
Target authority:
Cluster:
Risk:

### Preconditions
- Target multisig exists and owners/quorum are verified.
- Recovery path is documented.
- Dry run or devnet rehearsal completed where possible.
- Team has explicit confirmation window.

### Steps
1. Verify current authority on explorer/CLI.
2. Prepare transfer transaction.
3. Have required signers review exact target address.
4. Execute transfer.
5. Verify new authority on-chain.
6. Update docs, env references, and runbooks.
7. Add monitoring alert for future authority changes.

### Rollback
Describe whether rollback is possible. Some authority transfers are intentionally hard to reverse.
```

## Red Flags

- Production upgrade authority in an unchecked local keypair.
- Treasury wallet controlled by one browser extension wallet.
- Same key used across devnet and mainnet.
- CI can deploy mainnet without human review.
- Frontend deploy can silently change program IDs.
- No owner knows how to pause, upgrade, or disable a failing flow.
