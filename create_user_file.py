import json
import random
import string

# Определяем структуру, аналогичную Rust-структуре
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Создаем экземпляр структуры User
user = User("Alice", 30)

# Генерируем случайное имя файла
random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
filename = f"{random_filename}.json"

# Сохраняем структуру в файл в формате JSON
with open(filename, 'w') as file:
    json.dump({"name": user.name, "age": user.age}, file)

print(f"Структура пользователя сохранена в файл: {filename}")