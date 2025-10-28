# Generate a random filename
$randomName = "processes_" + (Get-Random -Maximum 10000) + ".csv"

# Get the list of processes and export to CSV with the random filename
Get-Process | Export-Csv -Path $randomName -NoTypeInformation

Write-Output "Process list saved to $randomName"