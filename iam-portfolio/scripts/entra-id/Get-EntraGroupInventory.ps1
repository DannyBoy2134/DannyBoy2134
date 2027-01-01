<#
.SYNOPSIS
    Export a read-only inventory of Microsoft Entra groups.
.DESCRIPTION
    Uses Microsoft Graph delegated read-only access. No directory objects are modified.
    Run only in an isolated lab tenant with fictional identities.
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [ValidateNotNullOrEmpty()]
    [string]$OutputPath = '.\output\entra-groups.csv'
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

Import-Module Microsoft.Graph.Authentication -ErrorAction Stop
Import-Module Microsoft.Graph.Groups -ErrorAction Stop

if (Get-MgContext) {
    throw 'A Microsoft Graph session is already open. Use a fresh PowerShell process.'
}

try {
    Connect-MgGraph -Scopes 'Group.Read.All' -ContextScope Process -NoWelcome -ErrorAction Stop
    $context = Get-MgContext
    if ($null -eq $context -or $context.AuthType -ne 'Delegated' -or 'Group.Read.All' -notin $context.Scopes) {
        throw 'Graph context does not contain the expected delegated read-only scope.'
    }

    $groups = Get-MgGroup -All -Property 'id,displayName,description,groupTypes,mailEnabled,securityEnabled,visibility' |
        Select-Object DisplayName,Description,SecurityEnabled,MailEnabled,Visibility,
            @{Name='MembershipType';Expression={ if ($_.GroupTypes -contains 'DynamicMembership') { 'Dynamic' } else { 'Assigned' } }},
            @{Name='GroupTypes';Expression={ @($_.GroupTypes) -join ';' }}

    $parent = Split-Path -Parent $OutputPath
    if ($parent -and -not (Test-Path -LiteralPath $parent)) {
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
    }
    $groups | Export-Csv -LiteralPath $OutputPath -NoTypeInformation -Encoding utf8
    Write-Host "Exported $($groups.Count) group record(s) to $OutputPath"
    Write-Warning 'Review and redact local output before sharing. Do not commit tenant-specific exports.'
}
finally {
    Disconnect-MgGraph -ErrorAction SilentlyContinue | Out-Null
}
