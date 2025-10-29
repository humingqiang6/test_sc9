import json
import random
import string

# Данные о книге
data = {
    'title': 'The Art of Programming',
    'author': 'John Doe',
    'year': 2023,
    'genre': 'Computer Science',
    'pages': 350
}

# Генерация случайного имени файла
filename = ''.join(random.choices(string.ascii_letters + string.digits, k=12)) + '.json'

# Запись данных в JSON-файл
with open(filename, 'w', encoding='utf-8') as f:
    json.dump(data, f, ensure_ascii=False, indent=2)

print(f'Created file: {filename}')