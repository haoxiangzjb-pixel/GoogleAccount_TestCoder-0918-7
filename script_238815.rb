#!/usr/bin/env ruby

# Ruby script to demonstrate using blocks to iterate through an array and print elements

# Define an array of sample elements
array = ["apple", "banana", "cherry", "date", "elderberry"]

puts "Using each block to iterate through the array:"
array.each do |element|
  puts element
end

puts "\nUsing each block with index:"
array.each_with_index do |element, index|
  puts "#{index + 1}. #{element}"
end

puts "\nUsing map block to transform and print:"
doubled_array = array.map do |element|
  "#{element} (#{element.length} characters)"
end
doubled_array.each { |element| puts element }

puts "\nUsing select block to filter and print:"
long_names = array.select { |element| element.length > 5 }
puts "Elements with more than 5 characters:"
long_names.each { |element| puts element }