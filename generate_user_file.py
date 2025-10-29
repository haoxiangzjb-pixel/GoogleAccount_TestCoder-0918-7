import random
import string

# Определяем структуру пользователя
user_struct = {
    "name": "John Doe",
    "age": 30
}

# Генерируем случайное имя файла
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
filename = f"{random_filename}.txt"

# Сохраняем информацию о структуре в файл
with open(filename, 'w') as f:
    f.write(f"User Structure:\n")
    f.write(f"Name: {user_struct['name']}\n")
    f.write(f"Age: {user_struct['age']}\n")

print(f"Структура пользователя сохранена в файл: {filename}")
print(f"Имя: {user_struct['name']}, Возраст: {user_struct['age']}")