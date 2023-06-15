#Requires -Modules ActiveDirectory
<#
.SYNOPSIS
    Creates Active Directory users from users.csv.
.EXAMPLE
    .\import-users.ps1 -WhatIf
    Shows what would be created without changing anything.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [Parameter(Mandatory)]
    [securestring]$Password
)

$ErrorActionPreference = 'Stop'

$users = Import-Csv -Path (Join-Path $PSScriptRoot 'users.csv') -Encoding UTF8

# Stop before creating anyone if a target OU is missing
$users.Path | Sort-Object -Unique | ForEach-Object {$null = Get-ADOrganizationalUnit -Identity $_}

# One query up front instead of one per user
$existingUpns = @(Get-ADUser -Filter *).UserPrincipalName

$created = 0
$skipped = 0
$failed = 0

foreach ($user in $users) {
    if ($user.UserPrincipalName -in $existingUpns) {
        $skipped++
        continue
    }

    $newUser = @{
        Name                  = $user.DisplayName
        GivenName             = $user.GivenName
        Surname               = $user.Surname
        DisplayName           = $user.DisplayName
        SamAccountName        = $user.UserPrincipalName.Split('@')[0]
        UserPrincipalName     = $user.UserPrincipalName
        Path                  = $user.Path
        AccountPassword       = $Password
        ChangePasswordAtLogon = $false
        Enabled               = $true
    }

    if (-not $PSCmdlet.ShouldProcess($user.UserPrincipalName, 'Create user')) { continue }

    try {
        New-ADUser @newUser
        $created++
    }
    catch {
        $failed++
        Write-Warning "$($user.UserPrincipalName): $($_.Exception.Message)"
    }
}

"Created: $created, already existed: $skipped, failed: $failed"
