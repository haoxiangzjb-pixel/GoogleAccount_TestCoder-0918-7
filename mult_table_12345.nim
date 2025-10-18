# Процедура для вывода таблицы умножения
proc printMultiplicationTable(size: int = 10) =
  # Печатаем заголовок
  stdout.write("   ")
  for i in 1..size:
    stdout.write align($i, 4)
  echo ""
  
  # Печатаем разделитель
  stdout.write("   ")
  for i in 1..size:
    stdout.write "----"
  echo ""
  
  # Печатаем строки таблицы
  for i in 1..size:
    stdout.write align($i, 2) & "|"
    for j in 1..size:
      stdout.write align($(i * j), 4)
    echo ""

# Пример использования
printMultiplicationTable(10)