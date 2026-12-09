<#
  HomeLab snapshot helper. Only acts on VMs whose names start with "LAB-".

  Usage (PowerShell, from the Scripts folder):
    .\lab-snapshots.ps1 list                      # list lab VMs, their state and snapshots
    .\lab-snapshots.ps1 snapshot baseline         # snapshot every lab VM with the name "baseline"
    .\lab-snapshots.ps1 restore baseline          # power off every lab VM and restore "baseline"
    .\lab-snapshots.ps1 stop                      # power off every running lab VM

  If Windows blocks the script, run once in that PowerShell window:
    Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
#>
param(
    [Parameter(Mandatory = $true, Position = 0)]
    [ValidateSet("list", "snapshot", "restore", "stop")]
    [string]$Action,
    [Parameter(Position = 1)]
    [string]$Name = "baseline"
)

$VBox = "C:\Program Files\Oracle\VirtualBox\VBoxManage.exe"
if (-not (Test-Path $VBox)) { Write-Error "VBoxManage not found at $VBox"; exit 1 }

function Get-LabVMs {
    & $VBox list vms | ForEach-Object {
        if ($_ -match '^"(?<n>LAB-[^"]+)"') { $Matches['n'] }
    }
}
function Get-RunningVMs {
    & $VBox list runningvms | ForEach-Object {
        if ($_ -match '^"(?<n>[^"]+)"') { $Matches['n'] }
    }
}

$vms = @(Get-LabVMs)
if ($vms.Count -eq 0) { Write-Host 'No VMs named "LAB-..." found.'; exit 0 }
$running = @(Get-RunningVMs)

switch ($Action) {
    "list" {
        foreach ($vm in $vms) {
            $state = if ($running -contains $vm) { "running" } else { "off" }
            Write-Host "== $vm ($state)"
            & $VBox snapshot $vm list 2>$null
            if ($LASTEXITCODE -ne 0) { Write-Host "   (no snapshots)" }
        }
    }
    "snapshot" {
        foreach ($vm in $vms) {
            Write-Host "Snapshotting $vm as '$Name'..."
            & $VBox snapshot $vm take $Name --description "Taken by lab-snapshots.ps1 on $(Get-Date -Format s)"
        }
    }
    "restore" {
        foreach ($vm in $vms) {
            if ($running -contains $vm) {
                Write-Host "Powering off $vm..."
                & $VBox controlvm $vm poweroff
                Start-Sleep -Seconds 3
            }
            Write-Host "Restoring $vm to '$Name'..."
            & $VBox snapshot $vm restore $Name
        }
    }
    "stop" {
        foreach ($vm in $vms) {
            if ($running -contains $vm) {
                Write-Host "Powering off $vm..."
                & $VBox controlvm $vm poweroff
            }
        }
    }
}
