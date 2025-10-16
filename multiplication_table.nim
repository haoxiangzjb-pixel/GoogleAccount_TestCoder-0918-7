# Процедура для вывода таблицы умножения
proc printMultiplicationTable(size: int = 10) =
  # Вывод заголовков столбцов
  stdout.write("   |")
  for i in 1..size:
    stdout.write align($i, 4)
  stdout.write("\n")
  
  # Вывод разделителя
  stdout.write("---|")
  for i in 1..size:
    stdout.write("----")
  stdout.write("\n")
  
  # Вывод строк таблицы
  for i in 1..size:
    stdout.write align($i, 3) & "|"
    for j in 1..size:
      stdout.write align($(i * j), 4)
    stdout.write("\n")

# Пример использования
printMultiplicationTable(10)