import strutils

proc printMultiplicationTable(size: int) =
  ## Prints a multiplication table of the given size
  # Print the header
  stdout.write("   |")
  for i in 1..size:
    stdout.write(($i).align(4))
  stdout.write("\n")
  
  # Print separator
  stdout.write("---|")
  for i in 1..size:
    stdout.write("----")
  stdout.write("\n")
  
  # Print the table
  for i in 1..size:
    stdout.write(($i).align(3))
    stdout.write("|")
    for j in 1..size:
      stdout.write(($(i * j)).align(4))
    stdout.write("\n")

# Example usage
printMultiplicationTable(10)