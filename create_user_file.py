import random
import string

# Определяем структуру пользователя с полями имя и возраст
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Создаем экземпляр пользователя
user = User("Alice", 30)

# Генерируем случайное имя файла
random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
filename = f"user_data_{random_string}.txt"

# Сохраняем данные пользователя в файл
with open(filename, 'w', encoding='utf-8') as file:
    file.write(f"Name: {user.name}, Age: {user.age}")

print(f"Данные пользователя сохранены в файл: {filename}")