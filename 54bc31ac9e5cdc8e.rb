arr = ['apple', 'banana', 'cherry', 'date']
arr.each { |element| puts element }

even_numbers = (1..10).select { |n| n.even? }
even_numbers.each { |num| puts num }

doubled = [1, 2, 3, 4].map { |n| n * 2 }
doubled.each { |num| puts num }