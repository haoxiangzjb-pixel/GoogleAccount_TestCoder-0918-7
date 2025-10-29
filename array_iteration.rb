#!/usr/bin/env ruby

# 定义一个数组
array = ['apple', 'banana', 'cherry', 'date', 'elderberry']

# 使用each块遍历数组并打印每个元素
puts "遍历数组元素："
array.each do |element|
  puts element
end

# 另一种使用块的方式 - 使用花括号语法
puts "\n使用花括号语法遍历："
array.each { |element| puts "元素: #{element}" }

# 使用索引和元素的遍历
puts "\n使用索引和元素遍历："
array.each_with_index do |element, index|
  puts "索引 #{index}: #{element}"
end