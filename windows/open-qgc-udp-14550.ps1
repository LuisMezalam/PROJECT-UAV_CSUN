# Run this in an elevated PowerShell window on the QGroundControl laptop.

$RuleName = "QGroundControl MAVLink UDP 14550"

if (-not (Get-NetFirewallRule -DisplayName $RuleName -ErrorAction SilentlyContinue)) {
    New-NetFirewallRule `
        -DisplayName $RuleName `
        -Direction Inbound `
        -Protocol UDP `
        -LocalPort 14550 `
        -Action Allow
}

Get-NetFirewallRule -DisplayName $RuleName
