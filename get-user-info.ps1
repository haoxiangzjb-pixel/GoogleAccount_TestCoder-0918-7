# PowerShell script to get current user information and save to a randomly named .ps1 file

# Get current user information
$userInfo = Get-ComputerInfo | Select-Object WindowsProductName, WindowsVersion, CsUserName, CsDomain
$currentPrincipal = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$userPrincipal = New-Object System.Security.Principal.WindowsPrincipal($currentPrincipal)
$isAdmin = $userPrincipal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator)

# Create a custom object with user information
$userDetails = [PSCustomObject]@{
    "Username" = $userInfo.CsUserName
    "Domain" = $userInfo.CsDomain
    "WindowsProductName" = $userInfo.WindowsProductName
    "WindowsVersion" = $userInfo.WindowsVersion
    "IsAdministrator" = $isAdmin
    "SID" = $currentPrincipal.User.Value
    "Timestamp" = Get-Date
}

# Generate a random filename
$randomName = "UserInfo_" + (Get-Random -Maximum 100000) + ".ps1"

# Save user information to the randomly named file
$userDetails | Out-File -FilePath $randomName -Encoding UTF8

Write-Host "Current user information:"
$userDetails | Format-List | Out-String

Write-Host "User information saved to: $randomName"