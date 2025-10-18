# Генерация случайного имени файла
$randomName = "processes_" + (Get-Random -Maximum 99999) + ".txt"

# Получение списка процессов и сохранение в файл
Get-Process | Out-File -FilePath $randomName -Encoding UTF8

Write-Host "Список процессов сохранен в файл: $randomName"