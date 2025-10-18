fun filterStrings(inputList: List<String>, minLength: Int): List<String> {
    return inputList.filter { it.length >= minLength }
}

fun main() {
    val strings = listOf("apple", "banana", "cherry", "date", "elderberry")
    val filtered = filterStrings(strings, 6)
    println(filtered)
}