#!/usr/bin/env ruby

# Create an array of sample elements
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

puts "Iterating through array using each block:"
array.each do |element|
  puts element
end

puts "\nIterating through array using map block:"
doubled = array.select { |element| element.is_a?(Numeric) }.map { |num| num * 2 }
puts "Doubled numeric values: #{doubled}"

puts "\nUsing collect block to transform elements:"
transformed = array.collect do |element|
  if element.is_a?(String)
    element.upcase
  elsif element.is_a?(Numeric)
    element ** 2
  else
    element
  end
end
puts "Transformed array: #{transformed}"