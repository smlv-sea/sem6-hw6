-- Задача 5Б: все различные цифры из десятичной записи числа

-- Функция для получения всех цифр числа (с повторениями)
digits :: Integer -> [Int]
digits 0 = [0]
digits n = helper (abs n)
  where
    helper 0 = []
    helper m = helper (m `div` 10) ++ [fromIntegral (m `mod` 10)]

-- Функция для удаления повторяющихся цифр
nub :: [Int] -> [Int]
nub [] = []
nub (x:xs) = x : nub (filter (/= x) xs)

-- Основная функция
void :: Integer -> [Int]
void = nub . digits