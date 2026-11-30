<#
.SYNOPSIS
  Turns on sensitivity labels for Microsoft 365 groups, Teams and SharePoint sites (container labels).

.DESCRIPTION
  Clears the Purview banner "You can now create sensitivity labels with privacy and access control
  settings for Teams, SharePoint sites, and Microsoft 365 Groups".

    1. Sets EnableMIPLabels = True in the tenant's Entra "Group.Unified" directory setting
       (creates the setting from its template if the tenant doesn't have one yet).
    2. Syncs the sensitivity labels to Entra ID (Execute-AzureAdLabelSync).

  After this, labels can be given the "Groups & sites" scope (privacy, guest access, external
  sharing, unmanaged-device access) and applied to engagement Teams/sites (SoA-18).
  It can take a few hours before the label option appears when creating a team or site.

  Needs: Global Administrator (or Groups Administrator + Compliance Administrator), Entra ID P1+.

.EXAMPLE
  .\03-Enable-ContainerLabels.ps1 -WhatIf
  .\03-Enable-ContainerLabels.ps1
#>
[CmdletBinding(SupportsShouldProcess)]
param()

$ErrorActionPreference = 'Stop'

# ---- 1. Entra directory setting ----
# Microsoft's guide for group/site labels uses the beta directory-setting cmdlets
# (Install-Module Microsoft.Graph.Beta.Identity.DirectoryManagement -Scope CurrentUser, once)
Import-Module Microsoft.Graph.Beta.Identity.DirectoryManagement
Connect-MgGraph -Scopes 'Directory.ReadWrite.All' -NoWelcome

$setting = Get-MgBetaDirectorySetting -All | Where-Object DisplayName -eq 'Group.Unified'

if (-not $setting) {
    $template = Get-MgBetaDirectorySettingTemplate -All | Where-Object DisplayName -eq 'Group.Unified'
    # Start from the template defaults so no other group setting changes.
    $values = foreach ($v in $template.Values) {
        @{ name = $v.Name; value = $(if ($v.Name -eq 'EnableMIPLabels') { 'True' } else { $v.DefaultValue }) }
    }
    if ($PSCmdlet.ShouldProcess('Group.Unified', 'Create directory setting with EnableMIPLabels=True')) {
        New-MgBetaDirectorySetting -BodyParameter @{ templateId = $template.Id; values = @($values) } | Out-Null
        Write-Host 'created Group.Unified setting with EnableMIPLabels = True' -ForegroundColor Green
    }
} else {
    $current = ($setting.Values | Where-Object Name -eq 'EnableMIPLabels').Value
    if ($current -eq 'True') {
        Write-Host 'EnableMIPLabels is already True'
    } elseif ($PSCmdlet.ShouldProcess('Group.Unified', "Set EnableMIPLabels from '$current' to True")) {
        # Send every value back unchanged except EnableMIPLabels.
        $values = foreach ($v in $setting.Values) {
            @{ name = $v.Name; value = $(if ($v.Name -eq 'EnableMIPLabels') { 'True' } else { $v.Value }) }
        }
        Update-MgBetaDirectorySetting -DirectorySettingId $setting.Id -BodyParameter @{ values = @($values) }
        Write-Host 'updated EnableMIPLabels = True' -ForegroundColor Green
    }
}

# ---- 2. Sync labels to Entra ID ----
if ($PSCmdlet.ShouldProcess('Sensitivity labels', 'Sync to Entra ID (Execute-AzureAdLabelSync)')) {
    Import-Module ExchangeOnlineManagement
    Connect-IPPSSession -ShowBanner:$false
    Execute-AzureAdLabelSync
    Write-Host 'label sync to Entra ID requested' -ForegroundColor Green
}

Write-Host "`nNext: in Purview, give the labels to be used on engagement Teams/sites the 'Groups & sites' scope" -ForegroundColor Cyan
Write-Host "(e.g. Confidential \ Engagement Restricted: private, no guests). The banner can take a few hours to clear."
