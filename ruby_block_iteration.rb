#!/usr/bin/env ruby

# Create an array of elements
elements = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts "Using .each block to iterate through array:"
elements.each do |element|
  puts element
end

puts "\nUsing .each_with_index block:"
elements.each_with_index do |element, index|
  puts "#{index}: #{element}"
end

puts "\nUsing block with array of numbers:"
numbers = [1, 2, 3, 4, 5]
doubled = numbers.map { |num| num * 2 }
puts "Original: #{numbers.inspect}"
puts "Doubled: #{doubled.inspect}"

puts "\nUsing select block to filter elements:"
long_names = elements.select { |element| element.length > 5 }
puts "Elements with length > 5: #{long_names.inspect}"