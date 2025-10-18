// Замыкание Groovy для фильтрации списка
def filterClosure = { list ->
    list.findAll { it > 5 }
}

// Пример использования
def numbers = [1, 3, 6, 8, 2, 9, 4, 10]
def filteredNumbers = filterClosure(numbers)
println "Оригинальный список: $numbers"
println "Отфильтрованный список (числа > 5): $filteredNumbers"