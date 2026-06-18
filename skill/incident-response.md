# Incident Response

Use this file for active or suspected production incidents.

## First Response

Do not start with a broad audit. Stabilize the incident.

1. State the suspected severity.
2. Identify user impact and blast radius.
3. Preserve evidence: signatures, logs, slots, commits, deploy IDs, screenshots.
4. Stop the bleeding if a reversible mitigation exists.
5. Assign roles: commander, chain investigator, app investigator, comms, signer.
6. Keep a timestamped timeline.

## Severity

- `SEV0`: active exploit, funds at risk, authority/key compromise, irreversible protocol damage
- `SEV1`: primary product flow down, users cannot transact, incorrect balances or claims
- `SEV2`: degraded service, delayed confirmations, partial indexer/RPC outage
- `SEV3`: minor bug, support issue, or operational warning

## Triage Questions

Ask only what is needed to move:

- What changed recently? Commit, deploy, config, program upgrade, RPC provider, feature flag.
- What is the affected cluster and program ID?
- Is user value or authority at risk?
- Can users still sign or are transactions failing before wallet approval?
- Do signatures land on chain?
- Is on-chain state correct while UI/indexer is wrong?
- Is a pause/freeze/disable path available and tested?
- Who can sign emergency transactions?

## Evidence Log

Record:

- incident start time and detection source
- affected flows and user segments
- relevant signatures, accounts, slots, and program logs
- frontend deploy ID and backend version
- RPC/provider status
- mitigation decisions and who approved them
- user communications sent

## Mitigation Menu

Choose the least risky mitigation that reduces blast radius:

- disable or hide a broken frontend action
- raise confirmation timeout or improve user messaging
- switch read RPC provider
- pause worker or crank
- pause/freeze protocol feature if designed and rehearsed
- rotate exposed API key
- revoke compromised authority
- deploy frontend rollback
- program upgrade only after exact impact and signer path are understood

Avoid:

- double-sending user transactions blindly
- changing mainnet authorities during confusion without a verified target address
- deleting logs or redeploy evidence
- promising recovery before chain state is verified

## Communications

Good incident comms are specific and calm:

- what is affected
- what users should or should not do
- whether funds are believed to be safe
- what the team is doing now
- next update time

Do not speculate about root cause in public before evidence supports it.

## Postmortem

Produce within 48 hours for SEV0/SEV1:

```markdown
# Incident Postmortem

Date:
Severity:
Status:

## Summary

## Impact

## Timeline

## Root Cause

## What Worked

## What Failed

## Corrective Actions
| Action | Owner | Priority | Due date |
| --- | --- | --- | --- |

## Follow-Up Tests and Alerts
```
