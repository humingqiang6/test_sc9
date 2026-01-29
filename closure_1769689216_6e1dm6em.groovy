// Groovy Closure for List Filtering
// Generated file: closure_1769689216_6e1dm6em.groovy

// Замыкание для фильтрации списка
def filterList = { List list, Closure predicate ->
    list.findAll(predicate)
}

// Пример использования:
// def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
// def evenNumbers = filterList(numbers) { it % 2 == 0 }
// println evenNumbers
