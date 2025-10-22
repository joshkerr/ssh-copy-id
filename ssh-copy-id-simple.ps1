#!/usr/bin/env pwsh
<#
.SYNOPSIS
    Simple SSH key copy utility for Windows
.DESCRIPTION
    Copies SSH public key to remote host for passwordless authentication
.PARAMETER Target
    Username@hostname (e.g., user@example.com)
.EXAMPLE
    .\ssh-copy-id-simple.ps1 user@example.com
#>

param(
    [Parameter(Mandatory=$true)]
    [string]$Target
)

function Get-SSHPublicKey {
    $sshDir = Join-Path $env:USERPROFILE ".ssh"
    $keys = @("id_rsa.pub", "id_ed25519.pub", "id_ecdsa.pub")
    
    foreach ($key in $keys) {
        $keyPath = Join-Path $sshDir $key
        if (Test-Path $keyPath) {
            return Get-Content $keyPath -Raw | ForEach-Object { $_.Trim() }
        }
    }
    throw "No SSH public key found in $sshDir"
}

try {
    Write-Host "SSH Copy ID - Simple Version" -ForegroundColor Green
    
    # Parse username@hostname
    if ($Target -notmatch "^(.+)@(.+)$") {
        throw "Invalid target format. Use: username@hostname"
    }
    
    $username = $matches[1]
    $hostname = $matches[2]
    
    # Get public key
    $publicKey = Get-SSHPublicKey
    Write-Host "Found SSH public key" -ForegroundColor Green
    
    # Create the command to run on remote host
    $remoteCommand = "mkdir -p ~/.ssh && chmod 700 ~/.ssh && echo '$publicKey' >> ~/.ssh/authorized_keys && chmod 600 ~/.ssh/authorized_keys && echo 'Key added successfully'"
    
    Write-Host "Connecting to $Target..." -ForegroundColor Yellow
    Write-Host "Enter your password when prompted." -ForegroundColor Yellow
    
    # Execute SSH command
    ssh -o "StrictHostKeyChecking=no" $Target $remoteCommand
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "`nSUCCESS! SSH key copied to $Target" -ForegroundColor Green
        Write-Host "Test with: ssh $Target" -ForegroundColor Cyan
    } else {
        Write-Host "`nFailed to copy SSH key" -ForegroundColor Red
    }
    
} catch {
    Write-Error $_.Exception.Message
    Write-Host "`nManual steps:" -ForegroundColor Yellow
    Write-Host "1. ssh $Target" -ForegroundColor Cyan
    Write-Host "2. mkdir -p ~/.ssh && chmod 700 ~/.ssh" -ForegroundColor Cyan
    Write-Host "3. Add your public key to ~/.ssh/authorized_keys" -ForegroundColor Cyan
}