import random
import string

def generate_random_filename():
    """Генерирует случайное имя файла."""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(8))
    return f"{random_name}.py"

def hello_world():
    """Функция, которая выводит 'Привет, мир!'."""
    print('Привет, мир!')

# Сохраняем функцию в файл со случайным именем
filename = generate_random_filename()
with open(filename, 'w', encoding='utf-8') as file:
    file.write("def hello_world():\n    print('Привет, мир!')\n")

print(f"Функция сохранена в файл: {filename}")