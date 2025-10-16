# PowerShell script to get a list of processes and save to a file with a random name

# Generate a random filename using .NET's Path.GetRandomFileName method
$randomName = [System.IO.Path]::GetRandomFileName()
$fileName = "${randomName}.txt"

# Get the list of processes and save to the file
# Get-Process retrieves all running processes on the system
# Out-File writes the output to the specified file
Get-Process | Out-File -FilePath $fileName

# Output a confirmation message
Write-Output "Process list saved to $fileName"