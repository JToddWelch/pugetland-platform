# PowerShell inventory and Reader follow-up

Date: December 5, 2026  
Related: [Reader access case study](reader-access-validation.md)

This follow-up supersedes the earlier case study's pending tag-persistence check and untested resource-group-list visibility entry. Direct access to an unrelated resource group remains untested.

## Observed results

The operator ran read-only Az PowerShell commands in an administrator Cloud Shell session and supplied the output. These are operator-provided live command results, not execution by the assistant.

| Resource | Type | Location |
|---|---|---|
| swa-pugetland-prod | Microsoft.Web/staticSites | westus2 |

| Principal | Type | Role | Assignment scope |
|---|---|---|---|
| sg-pugetland-readers | Group | Reader | rg-pugetland-prod |
| Administrator account | User | Owner | Subscription |
| Administrator account | User | Owner | Parent management group |

The commands were Get-AzResource, Get-AzResourceGroup and Get-AzRoleAssignment -Scope at the resource-group resource ID. The returned assignment scopes distinguish the direct group assignment from inherited Owner access. This does not enumerate all effective permissions or prove group membership.

A fresh Get-AzResource query returned these tags:

| Key | Value |
|---|---|
| environment | training |
| project | puget-land-advisor |
| owner | JToddWelch |
| costCenter | training |

The proposed rbac-test tag was absent. This confirms the failed tag save did not persist the test tag at the time of the follow-up read.

A separate screenshot showed Finance Reader's resource-group list filtered to the lab subscription, with only rg-pugetland-prod visible. The personal-site resource group was absent. This is evidence of list visibility, not a direct-access authorization-denial test.

## Reusable script

[Get-PugetlandInventory.ps1](../../scripts/Get-PugetlandInventory.ps1) packages the read-only queries, requires an explicit expected subscription ID, pins queries to the captured context and returns structured objects.

From a checked-out repository in PowerShell with Az modules and an authenticated session:

```powershell
# Inspect the context and independently confirm the intended subscription first.
Get-AzContext

$inventory = ./scripts/Get-PugetlandInventory.ps1 -ExpectedSubscriptionId '<your-subscription-id>'

$inventory.Resources | Format-Table Name, ResourceType, Location
$inventory.RoleAssignments |
    Format-Table DisplayName, ObjectType, RoleDefinitionName, Scope -Wrap

$inventory.Resources |
    Where-Object Name -eq 'swa-pugetland-prod' |
    ForEach-Object { $_.Tags }
```

Substitute the intended subscription ID; the placeholder is not a usable value. The script does not authenticate or change subscriptions automatically. Read access to resources and role assignments is required. Directory name resolution may be limited by the caller's permissions.

The individual commands were exercised by the operator. The packaged script has not yet been executed against Azure; its first execution remains a follow-up validation task. No automated effective-access claim is made.

Cloud Shell was ephemeral. Repository files persist in GitHub, but files downloaded or created inside that shell disappear when its session ends unless saved elsewhere. Raw inventory may include personal names and scope IDs; do not commit it without review.

## Next checks

- Execute the packaged script and compare output to the recorded baseline.
- Test direct access to an unrelated resource group if stronger scope-denial evidence is needed.
- Verify a subsequent website deployment after legacy role cleanup.
