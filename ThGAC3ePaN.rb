#!/usr/bin/env ruby

# Create an example array
my_array = [1, 2, 3, 4, 5, "hello", "world"]

puts "Iterating through array using each block:"
my_array.each do |element|
  puts element
end

puts "\nUsing map block to transform elements:"
doubled = my_array.select { |element| element.is_a?(Numeric) }.map { |num| num * 2 }
puts doubled

puts "\nUsing select block to filter elements:"
words = my_array.select { |element| element.is_a?(String) }
puts words

puts "\nUsing block with index:"
my_array.each_with_index do |element, index|
  puts "Index #{index}: #{element}"
end