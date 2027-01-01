<#
.SYNOPSIS
    Create a read-only access snapshot for a fictional Active Directory lab user.
.DESCRIPTION
    Reads user attributes and direct group memberships. It does not create,
    modify, disable or delete AD objects. Review output before sharing.
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)][ValidateNotNullOrEmpty()][string]$Identity,
    [Parameter(Mandatory)][ValidateNotNullOrEmpty()][string]$OutputPath = '.\output\ad-user-access.csv'
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
Import-Module ActiveDirectory -ErrorAction Stop

$user = Get-ADUser -Identity $Identity -Properties Enabled,Department,Title,MemberOf,DistinguishedName
$memberships = @(Get-ADPrincipalGroupMembership -Identity $user |
    Sort-Object Name |
    Select-Object Name,GroupScope,GroupCategory,DistinguishedName)

$rows = foreach ($group in $memberships) {
    [pscustomobject]@{
        SamAccountName = $user.SamAccountName
        Enabled = $user.Enabled
        Department = $user.Department
        Title = $user.Title
        UserDistinguishedName = $user.DistinguishedName
        GroupName = $group.Name
        GroupScope = $group.GroupScope
        GroupCategory = $group.GroupCategory
        GroupDistinguishedName = $group.DistinguishedName
    }
}

$parent = Split-Path -Parent $OutputPath
if ($parent -and -not (Test-Path -LiteralPath $parent)) {
    New-Item -ItemType Directory -Path $parent -Force | Out-Null
}
$rows | Export-Csv -LiteralPath $OutputPath -NoTypeInformation -Encoding utf8
Write-Host "Read-only AD snapshot written to $OutputPath"
Write-Warning 'Review local output for user/domain identifiers before sharing. Do not commit raw exports.'
