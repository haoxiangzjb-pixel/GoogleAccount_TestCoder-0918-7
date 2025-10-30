#!/bin/bash

# Генерация случайного имени файла
random_name=$(cat /dev/urandom | tr -dc 'a-zA-Z0-9' | fold -w 16 | head -n 1)
file_name="point_${random_name}.dat"

# Запись данных точки в файл
echo "Point coordinates:" > "$file_name"
echo "x: 3.14" >> "$file_name"
echo "y: 2.71" >> "$file_name"

echo "Point data saved to $file_name"