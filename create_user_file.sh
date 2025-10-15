#!/bin/bash

# Генерируем случайное имя файла
RANDOM_FILENAME="user_data_$$.$(date +%s).json"

# Создаем JSON с данными пользователя
echo '{"name": "Alice", "age": 30}' > "$RANDOM_FILENAME"

echo "Данные пользователя сохранены в файл: $RANDOM_FILENAME"