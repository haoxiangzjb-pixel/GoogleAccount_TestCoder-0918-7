function Get-SystemInfo {
    <#
    .SYNOPSIS
        Obtém informações do sistema e salva em um arquivo com nome aleatório.
    
    .DESCRIPTION
        Esta função coleta informações detalhadas do sistema incluindo:
        - Informações do SO
        - Processador
        - Memória
        - Disco
        - Rede
        E salva em um arquivo JSON com nome aleatório.
    
    .PARAMETER OutputDir
        Diretório onde o arquivo será salvo (padrão: diretório atual)
    
    .EXAMPLE
        Get-SystemInfo
        # Salva no diretório atual com nome aleatório
    
    .EXAMPLE
        Get-SystemInfo -OutputDir "C:\Logs"
        # Salva no diretório C:\Logs
    #>
    
    param(
        [string]$OutputDir = (Get-Location).Path
    )
    
    # Gera nome aleatório para o arquivo
    $randomName = -join ((65..90) + (97..122) | Get-Random -Count 8 | ForEach-Object {[char]$_})
    $timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
    $fileName = "SystemInfo_${timestamp}_${randomName}.json"
    $filePath = Join-Path -Path $OutputDir -ChildPath $fileName
    
    # Coleta informações do sistema
    $systemInfo = @{
        Timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
        ComputerName = $env:COMPUTERNAME
        OS = @{
            Name = (Get-WmiObject -Class Win32_OperatingSystem).Caption
            Version = (Get-WmiObject -Class Win32_OperatingSystem).Version
            Architecture = (Get-WmiObject -Class Win32_OperatingSystem).OSArchitecture
            InstallDate = (Get-WmiObject -Class Win32_OperatingSystem).InstallDate
            LastBootUpTime = (Get-WmiObject -Class Win32_OperatingSystem).LastBootUpTime
        }
        Processor = @{
            Name = (Get-WmiObject -Class Win32_Processor).Name
            NumberOfCores = (Get-WmiObject -Class Win32_Processor).NumberOfCores
            NumberOfLogicalProcessors = (Get-WmiObject -Class Win32_Processor).NumberOfLogicalProcessors
            MaxClockSpeed = (Get-WmiObject -Class Win32_Processor).MaxClockSpeed
        }
        Memory = @{
            TotalPhysicalMemoryGB = [math]::Round((Get-WmiObject -Class Win32_ComputerSystem).TotalPhysicalMemory / 1GB, 2)
            FreePhysicalMemoryMB = [math]::Round((Get-WmiObject -Class Win32_OperatingSystem).FreePhysicalMemory / 1MB, 2)
        }
        Disk = Get-WmiObject -Class Win32_LogicalDisk | Where-Object {$_.DriveType -eq 3} | Select-Object DeviceID, 
            @{Name="SizeGB";Expression={[math]::Round($_.Size / 1GB, 2)}},
            @{Name="FreeSpaceGB";Expression={[math]::Round($_.FreeSpace / 1GB, 2)}}
        Network = Get-WmiObject -Class Win32_NetworkAdapterConfiguration | Where-Object {$_.IPEnabled} | Select-Object Description, IPAddress, MACAddress
    }
    
    # Converte para JSON e salva no arquivo
    $systemInfo | ConvertTo-Json -Depth 10 | Out-File -FilePath $filePath -Encoding UTF8
    
    Write-Host "Informações do sistema salvas em: $filePath" -ForegroundColor Green
    
    return $filePath
}
