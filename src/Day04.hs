module Day04 where

import AoC (Solution (Solution))
import Data.List (nub)

solution :: Solution
solution = Solution part1 part2

every:: Int -> [a] -> [a]
every _ []         = []
every n xs@(y : _) = y : every n (drop n xs)

groups:: Int -> [a] -> [[a]]
groups n xs = [every n (drop i xs) | i <- [0..(n-1)]]

instructions:: String -> Int
instructions s = head [ n | n <- [1..length s],  all (\g -> length (nub g) <= 1) (map (filter(/='?')) (groups n s)) ]

part1 :: String -> String
part1 = show . sum . map instructions . lines

joinlines:: String -> String
joinlines = concat . lines

part2 :: String -> String
part2 = part1 . joinlines
