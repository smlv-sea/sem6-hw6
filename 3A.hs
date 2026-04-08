-- Задача 3А: все ли слова в строке начинаются с одной и той же буквы?

import Data.Char (toLower)

void :: String -> Bool
void str
  | null ws   = True
  | otherwise = all sameLetter (tail ws)
  where
    ws = words str
    firstLetter = toLower (head (head ws)) --приводит к нижнему регистру первую букву первого слова
    sameLetter w = toLower (head w) == firstLetter --приводит к нижнему регистру первую букву других слов и сравнивает с первой буквой первого слова
    