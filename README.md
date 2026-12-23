# Access reviews for a CV review service

A support analyst has moved out of operations. Which permissions should follow them?

## Design

Microsoft Entra group membership and Azure RBAC solve different problems. The group identifies the people. A role assignment determines what those people can do at a given scope.

The support team needs resource metadata. Operations also needs diagnostic access. The fixture keeps both memberships separate. The Bicep example grants only Reader at resource group scope. The log entitlement has no live binding.

## Implementation

Review-Access.ps1 compares the desired team catalogue with a synthetic export. It proposes additions and removals and escalates groups outside its remit. A disabled account gets no desired groups.

## Trade-off

Direct user assignments make a single exception easy but complicate later reviews. For temporary privileged access, consider eligible assignments with approval through PIM.

## Troubleshooting

If a mover still has access, inspect inherited assignments, nested groups and direct grants before changing the catalogue. A disabled account also needs a session and token review.

## Reproduce locally

Run from this directory with PowerShell 7. The check uses synthetic inputs and does not need Azure credentials.

```sh
pwsh -NoProfile -File ./test.ps1
```

Four cases passed. The joiner needs one group, the mover loses log access, the leaver triggers two removals and one escalation, and the stable member needs no change.

This is an offline lab. Azure resources have not been deployed. The Bicep template has not been compiled.

## Design review

**Why can a former operator still see logs after group removal?** A subscription-level assignment can grant access independently. Check effective access at the target resource.
