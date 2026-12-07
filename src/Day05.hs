module Day05 where

import AoC (Solution (Solution))
import Data.List (nub)
import Data.Char (digitToInt)
import Numeric (showOct)
import Control.Monad (replicateM)
import Data.Set qualified as S

solution :: Solution
solution = Solution part1 part2

data Key = Number Int | Mul Int | Div Int | Replace Char Char | Octal | Backspace deriving Show

parse::String -> Key
parse ['[', d , ']']             = Number (digitToInt d)
parse ['[', '*', d, ']']         = Mul (digitToInt d)
parse ['[', '/', d, ']']         = Div (digitToInt d)
parse ['[', a ,'-', '>', b, ']'] = Replace a b
parse "[oct]"                    = Octal
parse "[bksp]"                   = Backspace
parse t                          = error ("unknown button: " <> t)

apply::Int -> Key -> Int
apply value (Number d)    = value * 10 + d
apply value (Mul d)       = value * d
apply value (Div d)       = value `div` d
apply value (Replace a b) = read (map (\c -> if c == a then b else c) (show value))
apply value Octal         = read (showOct value "")
apply value Backspace     = value `div` 10

overflow:: Int -> Int -> Int
overflow old new = if new > 9999 then old else new

overflowApply::Int -> Key -> Int
overflowApply value key = overflow value (apply value key)

part1 :: String -> String
part1 = show . sum . nub . map (foldl apply 0) . presses . map parse . words
    where
        presses keys = concatMap (`replicateM` keys) [0 .. 3]

reachable:: [Key] -> S.Set Int
reachable keys = go (S.singleton 0) (S.singleton 0)
    where
        go seen frontier
            | S.null frontier = seen
            | otherwise = go (S.union seen new) new
            where
                new = S.fromList [overflowApply v k | v <- S.toList frontier, k <- keys] S.\\ seen

part2 :: String -> String
part2  = show . sum . reachable . map parse . words
