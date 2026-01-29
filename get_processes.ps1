# Получаем список процессов
$processes = Get-Process

# Генерируем случайное имя файла с помощью GUID
$randomFileName = "$([guid]::NewGuid()).txt"
$filePath = Join-Path -Path $env:TEMP -ChildPath $randomFileName

# Сохраняем список процессов в файл
$processes | Out-File -FilePath $filePath

# Выводим путь к созданному файлу
Write-Host "Список процессов сохранен в файл: $filePath"
