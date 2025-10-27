# Процедура для вывода таблицы умножения
proc printMultiplicationTable() =
  echo "Таблица умножения:"
  echo "  "
  # Вывод заголовков столбцов
  stdout.write "   |"
  for i in 1..10:
    stdout.write($i & "   ")
  echo ""
  # Вывод разделительной линии
  stdout.write "---|"
  for i in 1..10:
    stdout.write("----")
  echo ""
  # Вывод строк таблицы
  for i in 1..10:
    stdout.write($i & "  |")
    for j in 1..10:
      let result = $(i * j)
      stdout.write(result & "   ") 
    echo ""

# Вызов процедуры
printMultiplicationTable()