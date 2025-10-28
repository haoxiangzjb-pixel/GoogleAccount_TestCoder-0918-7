factorial :: Integer -> Integer
factorial 0 = 1
factorial n = n * factorial (n - 1)

-- Example usage:
-- factorial 5 returns 120
main = print (factorial 5)
