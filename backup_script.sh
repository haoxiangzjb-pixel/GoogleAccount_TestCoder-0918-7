#!/bin/bash

# Проверяем, передан ли аргумент (имя файла для резервного копирования)
if [ $# -ne 1 ]; then
    echo "Использование: $0 <имя_файла>"
    exit 1
fi

# Получаем имя файла из аргумента
original_file="$1"

# Проверяем, существует ли файл
if [ ! -f "$original_file" ]; then
    echo "Файл $original_file не существует"
    exit 1
fi

# Генерируем случайное имя для резервной копии
backup_name=$(cat /dev/urandom | tr -dc 'a-zA-Z0-9' | fold -w 16 | head -n 1)

# Создаем резервную копию
cp "$original_file" "$backup_name"

echo "Резервная копия файла $original_file создана с именем $backup_name"