/**
 * Функция для фильтрации списка строк по заданному критерию
 * @param strings список строк для фильтрации
 * @param predicate лямбда-функция, определяющая критерий фильтрации
 * @return отфильтрованный список строк
 */
fun filterStrings(strings: List<String>, predicate: (String) -> Boolean): List<String> {
    return strings.filter { predicate(it) }
}

// Пример использования функции
fun main() {
    val stringList = listOf("apple", "banana", "cherry", "date", "elderberry")
    
    // Фильтрация строк, длина которых больше 5 символов
    val filteredByLength = filterStrings(stringList) { it.length > 5 }
    println("Строки с длиной > 5: $filteredByLength")
    
    // Фильтрация строк, начинающихся с буквы 'a'
    val filteredByPrefix = filterStrings(stringList) { it.startsWith('a') }
    println("Строки, начинающиеся с 'a': $filteredByPrefix")
    
    // Фильтрация строк, содержащих букву 'e'
    val filteredByContains = filterStrings(stringList) { it.contains('e') }
    println("Строки, содержащие 'e': $filteredByContains")
}