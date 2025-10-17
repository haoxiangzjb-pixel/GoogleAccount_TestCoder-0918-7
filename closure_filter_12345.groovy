// Groovy closure for filtering a list - this version filters even numbers
def filterClosure = { list ->
    return list.findAll { it % 2 == 0 }
}

// Example usage:
def testList = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def filteredList = filterClosure(testList)
println "Original list: ${testList}"
println "Filtered list (even numbers): ${filteredList}"

// This closure can be used to filter any list based on a condition