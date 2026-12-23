#Requires -Version 7
param([string]$Snapshot = "$PSScriptRoot/access.json")
$ErrorActionPreference = 'Stop'
$data = Get-Content -LiteralPath $Snapshot -Raw | ConvertFrom-Json
$ids = @{}
foreach ($user in $data.people) {
    if (-not $user.id -or $ids.ContainsKey($user.id)) { throw 'Missing or duplicate identity' }
    $ids[$user.id] = $true
    if ($user.enabled -isnot [bool]) { throw 'Expected a Boolean account state' }
    $desired = @()
    if ($user.enabled) {
        if (-not $data.teams.PSObject.Properties[$user.team]) { throw "Unknown team for $($user.id)" }
        $desired = @($data.teams.($user.team))
    }
    $current = @($user.groups | Sort-Object -Unique)
    foreach ($group in $current) {
        if ($group -notin $data.managedGroups) { $action = 'Escalate' }
        elseif ($group -notin $desired) { $action = 'Remove' }
        else { continue }
        [pscustomobject]@{Person=$user.id; Action=$action; Group=$group}
    }
    foreach ($group in $desired) {
        if ($group -notin $data.managedGroups) { throw "Unmanaged entitlement $group" }
        if ($group -notin $current) {
            [pscustomobject]@{Person=$user.id; Action='Request'; Group=$group}
        }
    }
}