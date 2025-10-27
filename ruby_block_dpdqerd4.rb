# Create an example array
array = [1, 2, 3, 4, 5, '''hello''', '''world''', 10]

# Use a block to iterate through the array and print each element
puts "Iterating through the array using a block:"
array.each do |element|
  puts element
end

# Alternative syntax using curly braces
puts "
Using alternative syntax with curly braces:"
fruits = ['''apple''', '''banana''', '''cherry''']
fruits.each { |fruit| puts fruit }