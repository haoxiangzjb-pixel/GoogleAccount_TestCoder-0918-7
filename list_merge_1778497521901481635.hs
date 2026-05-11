-- Функция для объединения двух списков
mergeLists :: [a] -> [a] -> [a]
mergeLists xs ys = xs ++ ys

-- Пример использования
main :: IO ()
main = do
    let list1 = [1, 2, 3]
    let list2 = [4, 5, 6]
    let merged = mergeLists list1 list2
    putStrLn $ "Список 1: " ++ show list1
    putStrLn $ "Список 2: " ++ show list2
    putStrLn $ "Объединенный список: " ++ show merged
