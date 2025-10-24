#!/usr/bin/env ruby

# Generate a random filename with .rb extension
def generate_random_filename
  chars = ('a'..'z').to_a + ('A'..'Z').to_a + ('0'..'9').to_a
  filename = (0...10).map { chars.sample }.join
  "#{filename}.rb"
end

# Ruby code that demonstrates using blocks to iterate through an array
ruby_code = <<~RUBY
  #!/usr/bin/env ruby

  # Create an array of elements
  elements = ['apple', 'banana', 'cherry', 'date', 'elderberry']

  puts "Using .each block to iterate through array:"
  elements.each do |element|
    puts element
  end

  puts "\\nUsing .each_with_index block:"
  elements.each_with_index do |element, index|
    puts "#{index}: #{element}"
  end

  puts "\\nUsing block with array of numbers:"
  numbers = [1, 2, 3, 4, 5]
  doubled = numbers.map { |num| num * 2 }
  puts "Original: #{numbers.inspect}"
  puts "Doubled: #{doubled.inspect}"

  puts "\\nUsing select block to filter elements:"
  long_names = elements.select { |element| element.length > 5 }
  puts "Elements with length > 5: #{long_names.inspect}"
RUBY

# Generate random filename
random_filename = generate_random_filename
puts "Generated random filename: #{random_filename}"

# Write the Ruby code to the randomly named file
File.write(random_filename, ruby_code)
puts "Ruby block iteration code saved to #{random_filename}"

# Execute the generated file to demonstrate it works
puts "\nExecuting the generated file:"
system("ruby", random_filename)