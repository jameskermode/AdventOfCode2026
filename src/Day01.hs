module Day01 where

import AoC (Solution (Solution))
import Data.List (sort, sortBy)
import Data.List.NonEmpty qualified as NE
import Data.Ord (Down (..), comparing)

solution :: Solution
solution = Solution part1 part2

sortDesc :: (Ord a) => [a] -> [a]
sortDesc = sortBy (comparing Down)

ids :: String -> [Int]
ids s = map read (lines s)

byCount :: (Ord a) => [a] -> [(Int, a)]
byCount = map (\g -> (length g, NE.head g)) . NE.group . sort

part1 :: String -> String
part1 = show . product . map snd . take 3 . sortDesc . byCount . ids

part2 :: String -> String
part2 = show . product . map snd . take 3 . sort . byCount . ids
