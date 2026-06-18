# Production Safety Rules

Apply these rules whenever editing or reviewing a Solana product that targets devnet, testnet, mainnet, or real users.

## Mainnet Confirmation

- Require explicit confirmation before sending, generating, or scripting a mainnet transaction.
- Repeat the cluster, program ID, signer role, and intended effect before a high-risk action.
- Prefer dry runs, simulations, and devnet rehearsals.

## Secret Safety

- Never request private keys, seed phrases, raw production secrets, or unmasked `.env` values.
- Do not print secrets in generated scripts, docs, logs, screenshots, or tests.
- Use secret names and masked examples.

## Authority Safety

- Flag single-hot-wallet upgrade or treasury authority as a launch risk.
- Verify authority target addresses before recommending transfers.
- Treat authority transfer rollback as unavailable unless proven otherwise.

## Transaction Safety

- Avoid infinite retries and blind duplicate sends.
- Persist pending signatures and reconcile against chain state.
- Separate user rejection, expired blockhash, insufficient funds, slippage, program error, and RPC failure messages.

## Reporting

- Separate known facts, assumptions, and unknowns.
- Attach evidence where possible: signatures, program IDs, commits, logs, dashboard links, and timestamps.
