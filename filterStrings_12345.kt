/**
 * Функция, которая фильтрует список строк, оставляя только те,
 * длина которых больше 3 символов
 */
fun filterStrings(stringList: List<String>): List<String> {
    return stringList.filter { it.length > 3 }
}

// Пример использования
fun main() {
    val strings = listOf("hi", "hello", "cat", "elephant", "dog", "python")
    val filtered = filterStrings(strings)
    println("Исходный список: $strings")
    println("Отфильтрованный список: $filtered")
}