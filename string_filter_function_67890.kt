/**
 * A Kotlin function that filters a list of strings based on a given predicate.
 * 
 * @param strings The input list of strings to filter
 * @param predicate A function that takes a string and returns a Boolean indicating whether to include it
 * @return A new list containing only the strings that match the predicate
 */
fun filterStrings(strings: List<String>, predicate: (String) -> Boolean): List<String> {
    return strings.filter(predicate)
}

// Example usage:
fun main() {
    val inputList = listOf("apple", "banana", "cherry", "date", "elderberry")
    
    // Filter strings that start with 'a'
    val filteredA = filterStrings(inputList) { it.startsWith('a') }
    println("Strings starting with 'a': $filteredA")
    
    // Filter strings with length greater than 5
    val filteredLength = filterStrings(inputList) { it.length > 5 }
    println("Strings with length > 5: $filteredLength")
    
    // Filter strings containing 'e'
    val filteredE = filterStrings(inputList) { it.contains('e') }
    println("Strings containing 'e': $filteredE")
}