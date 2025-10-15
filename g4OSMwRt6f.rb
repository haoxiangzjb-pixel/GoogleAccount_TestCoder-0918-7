#!/usr/bin/env ruby

# Create an example array
array = [1, 2, 3, 4, 5, 'hello', 'world', 10]

# Use a block to iterate through the array and print each element
puts "Iterating through the array using a block:"
array.each do |element|
  puts element
end

# Alternative syntax using curly braces
puts "\nUsing alternative syntax with curly braces:"
fruits = ['apple', 'banana', 'cherry']
fruits.each { |fruit| puts fruit }

# Using map to transform elements
puts "\nUsing map to transform elements:"
squared_numbers = [1, 2, 3, 4].map { |num| num * num }
puts squared_numbers

# Using select to filter elements
puts "\nUsing select to filter even numbers:"
even_numbers = [1, 2, 3, 4, 5, 6].select { |num| num.even? }
puts even_numbers