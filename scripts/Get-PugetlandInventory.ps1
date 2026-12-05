#Requires -Modules Az.Accounts, Az.Resources
<#
.SYNOPSIS
Reads resources, tags and role assignments for one resource group.
.DESCRIPTION
Requires an existing authenticated Az context. Does not change Azure resources,
select a subscription, export credentials or write files. Output includes names
and scope identifiers; review before publishing. Role assignments are not a
complete effective-permissions or group-membership audit.
.EXAMPLE
./scripts/Get-PugetlandInventory.ps1 -ExpectedSubscriptionId '<subscription-id>'
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [ValidateNotNullOrEmpty()]
    [string] $ExpectedSubscriptionId,

    [ValidateNotNullOrEmpty()]
    [string] $ResourceGroupName = 'rg-pugetland-prod'
)

$ErrorActionPreference = 'Stop'
$context = Get-AzContext
if (-not $context -or -not $context.Subscription.Id) {
    throw 'No active Azure subscription context. Authenticate and select the intended subscription first.'
}
if ($context.Subscription.Id -ne $ExpectedSubscriptionId) {
    throw 'Active subscription differs from ExpectedSubscriptionId. No inventory was collected.'
}

# Pin each query to the captured context instead of relying on later defaults.
$group = Get-AzResourceGroup -Name $ResourceGroupName -DefaultProfile $context
$resources = @(Get-AzResource -ResourceGroupName $ResourceGroupName -DefaultProfile $context)
$assignments = @(Get-AzRoleAssignment -Scope $group.ResourceId -DefaultProfile $context)

[pscustomobject]@{
    CollectedAtUtc = [DateTime]::UtcNow.ToString('o')
    ResourceGroupName = $ResourceGroupName
    SubscriptionId = $context.Subscription.Id
    Resources = @($resources | Sort-Object Name | ForEach-Object {
        [pscustomobject]@{
            Name = $_.Name
            ResourceType = $_.ResourceType
            Location = $_.Location
            Tags = $_.Tags
        }
    })
    RoleAssignments = @($assignments | Sort-Object RoleDefinitionName, DisplayName | ForEach-Object {
        [pscustomobject]@{
            DisplayName = $_.DisplayName
            ObjectType = $_.ObjectType
            RoleDefinitionName = $_.RoleDefinitionName
            Scope = $_.Scope
            AssignedAtResourceGroup = ($_.Scope -eq $group.ResourceId)
        }
    })
}
