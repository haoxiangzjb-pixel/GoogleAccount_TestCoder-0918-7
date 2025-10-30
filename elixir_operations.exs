# Crear una lista de ejemplo
numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]

# Filtrar números pares
filtered_numbers = Enum.filter(numbers, fn x -> rem(x, 2) == 0 end)

# Mapear para elevar al cuadrado los números filtrados
mapped_numbers = Enum.map(filtered_numbers, fn x -> x * x end)

# Mostrar resultados
IO.puts("Lista original: #{inspect(numbers)}")
IO.puts("Números pares: #{inspect(filtered_numbers)}")
IO.puts("Números pares elevados al cuadrado: #{inspect(mapped_numbers)}")

# Guardar resultados en un archivo
File.write("resultados_elixir.txt", """
Lista original: #{inspect(numbers)}
Números pares: #{inspect(filtered_numbers)}
Números pares elevados al cuadrado: #{inspect(mapped_numbers)}
""")

IO.puts("Resultados guardados en 'resultados_elixir.txt'")