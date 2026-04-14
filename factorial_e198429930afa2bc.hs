-- | Compute the factorial of a non-negative integer.
--   Returns an error for negative inputs.
factorial :: Integer -> Integer
factorial n
  | n < 0     = error "factorial: negative input"
  | n == 0    = 1
  | otherwise = n * factorial (n - 1)

-- Example usage:
-- main = print (factorial 5)  -- Output: 120
