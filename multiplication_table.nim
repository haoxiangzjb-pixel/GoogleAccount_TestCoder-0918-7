# Процедура для вывода таблицы умножения
import strutils

proc printMultiplicationTable(size: int = 10) =
  ## Выводит таблицу умножения размером size x size
  
  # Выводим заголовок
  stdout.write("    ")
  for i in 1..size:
    stdout.write(i, " ")
  echo ""
  
  # Выводим разделитель
  stdout.write("   ")
  for i in 1..size:
    stdout.write("---")
  echo ""
  
  # Выводим строки таблицы
  for i in 1..size:
    stdout.write(i, " | ")
    for j in 1..size:
      stdout.write((i * j).intToStr().align(2), " ")
    echo ""

# Пример использования
printMultiplicationTable(10)