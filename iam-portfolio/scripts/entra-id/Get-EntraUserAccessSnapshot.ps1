<#
.SYNOPSIS
    Read one Entra user's account state, direct group memberships and directory roles.
.DESCRIPTION
    Uses Microsoft Graph delegated read-only permissions. Does not modify directory state.
    Run only in an isolated lab tenant with a fictional test user.
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)][ValidateNotNullOrEmpty()][string]$UserPrincipalName,
    [Parameter(Mandatory)][ValidateNotNullOrEmpty()][string]$OutputPath = '.\output\entra-user-access.json'
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
Import-Module Microsoft.Graph.Authentication -ErrorAction Stop

if (Get-MgContext) {
    throw 'A Microsoft Graph session is already open. Start a fresh PowerShell process.'
}

$scopes = @('User.Read.All', 'GroupMember.Read.All', 'RoleManagement.Read.Directory')
try {
    Connect-MgGraph -Scopes $scopes -ContextScope Process -NoWelcome -ErrorAction Stop
    $context = Get-MgContext
    if ($null -eq $context -or $context.AuthType -ne 'Delegated') {
        throw 'Expected a delegated Graph session.'
    }
    foreach ($scope in $scopes) {
        if ($scope -notin $context.Scopes) { throw "Required scope not present: $scope" }
    }

    $escapedUpn = [uri]::EscapeDataString($UserPrincipalName)
    $userUri = 'https://graph.microsoft.com/v1.0/users/' + $escapedUpn + '?$select=id,displayName,userPrincipalName,accountEnabled,department,jobTitle'
    $user = Invoke-MgGraphRequest -Method GET -Uri $userUri -ErrorAction Stop

    $groupsUri = 'https://graph.microsoft.com/v1.0/users/' + $user.id + '/memberOf/microsoft.graph.group?$select=id,displayName,securityEnabled,groupTypes'
    $groups = @()
    do {
        $page = Invoke-MgGraphRequest -Method GET -Uri $groupsUri -ErrorAction Stop
        $groups += @($page.value | ForEach-Object {
            [pscustomobject]@{
                DisplayName = $_.displayName
                SecurityEnabled = $_.securityEnabled
                GroupTypes = @($_.groupTypes) -join ';'
            }
        })
        $groupsUri = $page.'@odata.nextLink'
    } while ($groupsUri)

    $rolesUri = 'https://graph.microsoft.com/v1.0/roleManagement/directory/roleAssignments?$filter=principalId%20eq%20' + $user.id + '&$expand=roleDefinition'
    $roles = @()
    do {
        $rolePage = Invoke-MgGraphRequest -Method GET -Uri $rolesUri -ErrorAction Stop
        $roles += @($rolePage.value | ForEach-Object {
            [pscustomobject]@{
                RoleName = $_.roleDefinition.displayName
                DirectoryScopeId = $_.directoryScopeId
                AppScopeId = $_.appScopeId
            }
        })
        $rolesUri = $rolePage.'@odata.nextLink'
    } while ($rolesUri)

    $report = [pscustomobject]@{
        GeneratedUtc = (Get-Date).ToUniversalTime().ToString('o')
        User = [pscustomobject]@{
            DisplayName = $user.displayName
            UserPrincipalName = $user.userPrincipalName
            AccountEnabled = $user.accountEnabled
            Department = $user.department
            JobTitle = $user.jobTitle
        }
        DirectGroups = $groups
        DirectDirectoryRoleAssignments = $roles
        Note = 'Read-only snapshot. Does not prove application authorisation or historical change sequence.'
    }

    $parent = Split-Path -Parent $OutputPath
    if ($parent -and -not (Test-Path -LiteralPath $parent)) {
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
    }
    $report | ConvertTo-Json -Depth 8 | Set-Content -LiteralPath $OutputPath -Encoding utf8
    Write-Host "Read-only access snapshot written to $OutputPath"
    Write-Warning 'The output may contain personal or tenant-specific data. Redact it and do not commit the raw JSON.'
}
finally {
    Disconnect-MgGraph -ErrorAction SilentlyContinue | Out-Null
}
