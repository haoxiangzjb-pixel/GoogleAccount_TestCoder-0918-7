// Замыкание для фильтрации списка
def filterClosure = { List list, Closure condition ->
    return list.findAll(condition)
}

// Примеры использования замыкания для фильтрации
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

// Фильтрация четных чисел
def evenNumbers = filterClosure(numbers) { it % 2 == 0 }

// Фильтрация чисел больше 5
def greaterThanFive = filterClosure(numbers) { it > 5 }

// Фильтрация нечетных чисел
def oddNumbers = filterClosure(numbers) { it % 2 != 0 }

// Фильтрация строк по длине (если бы у нас был список строк)
def words = ["hello", "world", "groovy", "closure", "filter"]
def longWords = filterClosure(words) { it.length() > 5 }

// Вывод результатов
println "Исходный список чисел: $numbers"
println "Четные числа: $evenNumbers"
println "Числа больше 5: $greaterThanFive"
println "Нечетные числа: $oddNumbers"
println ""
println "Список слов: $words"
println "Слова длиной больше 5 символов: $longWords"

// Показываем, что замыкание можно использовать повторно с разными условиями
def positiveNumbers = [-5, -2, 0, 3, 7, -1, 9]
def nonNegative = filterClosure(positiveNumbers) { it >= 0 }
println ""
println "Исходный список (с отрицательными числами): $positiveNumbers"
println "Неотрицательные числа: $nonNegative"

// Возврат замыкания для потенциального повторного использования
return filterClosure