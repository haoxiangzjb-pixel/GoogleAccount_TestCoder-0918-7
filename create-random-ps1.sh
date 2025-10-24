#!/bin/bash

# Generate a random filename with .ps1 extension
random_name="user-info-$(openssl rand -hex 8).ps1"

# Copy the PowerShell script content to the random-named file
cat > "/workspace/$random_name" << 'EOF'
# PowerShell script to get current user information
Write-Host "Getting current user information..."

# Get current user details
$user = Get-LocalUser -Name $env:USERNAME -ErrorAction SilentlyContinue
if ($user -eq $null) {
    # Fallback for different environments
    $userName = $env:USERNAME
    $userDomain = $env:USERDOMAIN
    Write-Host "Username: $userName"
    Write-Host "User Domain: $userDomain"
    Write-Host "Home Directory: $env:USERPROFILE"
} else {
    Write-Host "Username: $($user.Name)"
    Write-Host "Full Name: $($user.FullName)"
    Write-Host "Description: $($user.Description)"
    Write-Host "Enabled: $($user.Enabled)"
    Write-Host "Password Last Set: $($user.PasswordLastSet)"
    Write-Host "Last Logon: $($user.LastLogon)"
}

# Alternative method using environment variables
Write-Host ""
Write-Host "Environment Variables:"
Write-Host "USER: $env:USER"
Write-Host "USERNAME: $env:USERNAME"
Write-Host "USERDOMAIN: $env:USERDOMAIN"
Write-Host "HOMEPATH: $env:HOMEPATH"
Write-Host "HOMEDRIVE: $env:HOMEDRIVE"
Write-Host "ALLUSERSPROFILE: $env:ALLUSERSPROFILE"
Write-Host "APPDATA: $env:APPDATA"
Write-Host "LOCALAPPDATA: $env:LOCALAPPDATA"
EOF

echo "PowerShell script created: $random_name"