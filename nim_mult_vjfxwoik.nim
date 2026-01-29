# Процедура для вывода таблицы умножения в Nim

import strutils

proc printMultiplicationTable(n: int = 10) =
    ## Выводит таблицу умножения от 1 до n
    for i in 1..n:
        for j in 1..n:
            stdout.write((i * j).intToStr(10).align(4))
            if j < n:
                stdout.write " "
        echo ""

# Основная программа
echo "Таблица умножения (от 1 до 10):"
printMultiplicationTable(10)
