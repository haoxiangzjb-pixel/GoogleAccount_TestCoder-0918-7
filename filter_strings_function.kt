fun filterStringsStartingWithA(stringList: List<String>): List<String> {
    return stringList.filter { it.startsWith('A') }
}

// Пример использования
fun main() {
    val inputList = listOf("Apple", "Banana", "Avocado", "Cherry", "Apricot", "Blueberry")
    val filteredList = filterStringsStartingWithA(inputList)
    println("Отфильтрованный список: $filteredList")
}