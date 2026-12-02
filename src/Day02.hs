module Day02 where

import AoC (Solution (Solution))
import Data.List (delete, elemIndex, nub, sortOn)
import Data.Maybe (fromJust)

solution :: Solution
solution = Solution part1 part2

parse :: String -> String
parse = takeWhile (/= '\n')

idx :: Char -> Int
idx c = fromJust (elemIndex c "roygbv")

dist :: Char -> Char -> Int
dist a b = (idx b - idx a - 1) `mod` 6 + 1

steps :: String -> [Int]
steps program = zipWith dist ('r' : program) program

part1 :: String -> String
part1 = show . sum . steps . parse

greedyDist :: Char -> String -> Int
greedyDist _ "" = 0
greedyDist current program = d + greedyDist next (delete next program)
  where
    (d, next) = maximum [(dist current c, c) | c <- nub program]

greedyPart2 :: String -> String
greedyPart2 = show . greedyDist 'r' . parse

part2 :: String -> String
part2 = part1 . sortOn key . parse
  where
    key c = negate (idx c) `mod` 6
