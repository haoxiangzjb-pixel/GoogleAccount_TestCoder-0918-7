import uuid

def say_hello():
    print('Привет, мир!')

# Генерация случайного имени файла
random_filename = f"/workspace/{uuid.uuid4().hex}.py"

# Запись функции в файл
with open(random_filename, 'w', encoding='utf-8') as f:
    f.write("def say_hello():\n    print('Привет, мир!')\n\n# Вызов функции\nsay_hello()\n")

print(f"Файл сохранен как {random_filename}")