# Security Policy

This repository is an AI skill, not a wallet, signer, executable trading bot, or custody system.

## Supported Scope

Security reports should focus on:

- unsafe installation behavior
- instructions that could encourage private key or seed phrase disclosure
- misleading mainnet transaction guidance
- broken links to suspicious or replaced resources
- guidance that materially increases custody, authority, or user-fund risk

## Non-Goals

This skill does not:

- accept or store private keys
- send transactions
- connect to wallets
- run background services
- install opaque binaries

## Reporting

Open a GitHub issue or private advisory in the published repository. Include:

- affected file
- risk category
- reproduction or example prompt
- recommended correction, if known

Do not include real private keys, seed phrases, unmasked production secrets, or sensitive user data in reports.

## Safety Defaults

The skill is designed to:

- require explicit confirmation before mainnet actions
- refuse private keys, seed phrases, and unmasked secrets
- mark missing launch evidence as `unknown`
- prefer multisig custody for production authorities
- recommend reversible incident mitigations before irreversible changes
