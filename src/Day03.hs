module Day03 where

import AoC (Solution (Solution))
import qualified Data.Set as S

solution :: Solution
solution = Solution part1 part2

data V2 = V2 Int Int
  deriving (Eq, Ord, Show)

instance Num V2 where
  V2 a b + V2 c d = V2 (a + c) (b + d)
  V2 a b - V2 c d = V2 (a - c) (b - d)
  V2 a b * V2 c d = V2 (a * c) (b * d)
  abs (V2 a b)    = V2 (abs a) (abs b)
  signum (V2 a b) = V2 (signum a) (signum b)
  fromInteger n   = V2 (fromInteger n) (fromInteger n)

rot:: V2 -> V2
rot (V2 x y) = V2 (-y) x

parse::String -> S.Set V2
parse s = S.fromList [V2 r c | (r, row) <- zip [1..] (lines s), (c, ch) <- zip [1..] row, ch == '#']

data Squares = Aligned | Rotated deriving Show

check::Squares -> S.Set V2 -> Int
check squares cs = length [() |
        p <- ps,
        q <- ps,
        let v@(V2 dx dy)= q - p,
        dx > 0,
        dy >= 0,
        allowed dy,
        let rv = rot v,
        S.member (p + rv) cs,
        S.member (q + rv) cs
    ]
    where
        ps = S.toList cs
        allowed dy = case squares of
            Aligned -> dy == 0
            Rotated -> True


part1 :: String -> String
part1 = show . (check Aligned). parse

part2 :: String -> String
part2 = show . (check Rotated). parse
