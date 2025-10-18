#!/usr/bin/env ruby

# Define an array of elements
elements = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts "Using each block to iterate through the array:"
elements.each do |element|
  puts element
end

puts "\nUsing each_with_index block:"
elements.each_with_index do |element, index|
  puts "#{index + 1}. #{element}"
end

puts "\nUsing map block to transform elements:"
capitalized_elements = elements.map do |element|
  element.capitalize
end
puts capitalized_elements

puts "\nUsing select block to filter elements:"
long_elements = elements.select do |element|
  element.length > 5
end
puts long_elements