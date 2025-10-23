// Groovy closure for filtering a list
def filterClosure = { list, condition ->
    return list.findAll(condition)
}

// Example usage:
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterClosure(numbers) { it % 2 == 0 }
println "Original list: ${numbers}"
println "Even numbers: ${evenNumbers}"

def strings = ["apple", "banana", "cherry", "date", "elderberry"]
def longStrings = filterClosure(strings) { it.length() > 5 }
println "Original strings: ${strings}"
println "Strings longer than 5 characters: ${longStrings}"

// More complex example with a custom condition
def mixedList = [1, "hello", 3, "world", 5.5, "test", 7]
def stringElements = filterClosure(mixedList) { it instanceof String }
println "Mixed list: ${mixedList}"
println "String elements: ${stringElements}"