-- Задача 4А: максимальное из средних значений элементов непустых списков со списками

average :: [Double] -> Double
average xs = sum xs / fromIntegral (length xs)

-- Функция для списка списков
maxAverage :: [[Double]] -> Double
maxAverage lists = maximum (map average lists)

