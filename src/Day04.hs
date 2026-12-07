module Day04 where

import AoC (Solution (Solution))

solution :: Solution
solution = Solution part1 part2

every:: Int -> [a] -> [a]
every _ []         = []
every n xs@(y : _) = y : every n (drop n xs)

groups:: Int -> [a] -> [[a]]
groups n xs = [every n (drop i xs) | i <- [0..(n-1)]]

instructions:: String -> Int
instructions s = case [ n | n <- [1..length s],  all consistent (groups n s)] of
    n : _ -> n
    [] -> 0
    where
        consistent g = case filter(/='?') g of
            [] -> True
            (c : cs) -> all (== c) cs

part1 :: String -> String
part1 = show . sum . map instructions . lines

joinlines:: String -> String
joinlines = concat . lines

part2 :: String -> String
part2 = part1 . joinlines
