module Main (main) where

import AoC (Solution (part1, part2), inputPath, testInputPath)
import Data.Map.Strict qualified as Map
import Day02 qualified
import Day03 qualified
import Day04 qualified
import Days (days)
import Run (testInput)
import Test.Tasty (TestTree, defaultMain, testGroup)
import Test.Tasty.HUnit (assertFailure, testCase, (@?=))

main :: IO ()
main = defaultMain tests

-- Add a group per day with the answers the puzzle text gives for its worked
-- example. The example itself is read from @data/NN-test.txt@, and the day is
-- looked up in the table in @src/Days.hs@, so a new day needs one line here:
--
-- > testGroup "Day 2" [part1Example 2 "42"]
--
-- and @part2Example 2 "..."@ once part 2 is unlocked.
tests :: TestTree
tests =
  testGroup
    "AdventOfCode2026"
    [ testGroup
        "plumbing"
        [ testCase "input path is zero padded" $ inputPath 1 @?= "data/01.txt",
          testCase "day 1 is registered" $ Map.member 1 days @?= True
        ],
      testGroup "Day 1" [part1Example 1 "186276", part2Example 1 "193050"],
      testGroup
        "Day 2"
        ( [ testCase ("part 1 on " <> program) $ Day02.part1 (program <> "\n") @?= expected
          | (program, expected) <-
              [ ("obbvb", "16"),
                ("roygbv", "11"),
                ("vbgyor", "30"),
                ("vvvvvv", "35")
              ]
          ]
            <> [ testCase (name <> " on " <> program) $ part (program <> "\n") @?= expected
               | (name, part) <- [("part 2", Day02.part2), ("greedy part 2", Day02.greedyPart2)],
                 (program, expected) <-
                   [ ("rybryb", "32"),
                     ("vrvbvg", "33"),
                     ("groovyyoyo", "55"),
                     ("roygbvroygbvroygbv", "103")
                   ]
               ]
        ),
      testGroup
        "Day 3"
        ( [ testCase ("part " <> show n <> " map " <> show i <> " has " <> expected <> " squares") $
              part (unlines grid) @?= expected
          | (n, part, cases) <- [(1 :: Int, Day03.part1, day3Part1), (2, Day03.part2, day3Part2)],
            (i, (grid, expected)) <- zip [1 :: Int ..] cases
          ]
        ),
      testGroup
        "Day 4"
        ( [ testCase ("part 1 on " <> barcode) $ Day04.part1 (barcode <> "\n") @?= expected
          | (barcode, expected) <- day4Part1
          ]
            <> [ testCase "part 1 on the whole list" $
                   Day04.part1 (unlines (map fst day4Part1)) @?= "16",
                 testCase "part 2 on the joined document" $
                   Day04.part2 (unlines day4Part2) @?= "16"
               ]
        ),
      testGroup "Day 5" [part1Example 5 "4268", part2Example 5 "35332647"],
      testGroup "Day 6" []
    ]

-- | The example maps from the Day 3 puzzle text, with the number of squares
-- each contains.
day3Part1, day3Part2 :: [([String], String)]
day3Part1 =
  [ (["#...#", ".....", ".....", ".....", "#...#"], "1"),
    ([".#..#", ".....", ".....", ".#..#", "....."], "1"),
    ([".....", ".....", ".##..", ".##..", "....."], "1"),
    (["#.###", ".##.#", "##.##", ".#.#.", ".##.#"], "1"),
    (["#..#", ".##.", ".##.", "#..#"], "2"),
    (["#...#", ".....", "..#.#", ".....", "#.#.#"], "2"),
    (["#...#..", ".......", "..#...#", ".......", "#...#..", ".......", "..#...#"], "2"),
    ([".##..", ".##.#", ".....", "#.##.", "..##."], "2"),
    (["#.#.#", ".....", "#.#.#", ".....", "#.#.#"], "5"),
    (replicate 5 "#####", "30")
  ]
day3Part2 =
  [ (["#...#", ".....", ".....", ".....", "#...#"], "1"),
    ([".#...", "....#", ".....", "#....", "...#."], "1"),
    (["..#..", ".....", "#...#", ".....", "..#.."], "1"),
    (["....#..", ".......", "#......", ".......", "......#", ".......", "..#...."], "1"),
    (["#..#..#", ".......", ".......", "#..#..#", ".......", ".......", "#..#..#"], "6"),
    (["..#....", "....#..", ".#....#", "...#...", "#....#.", "..#....", "....#.."], "6"),
    (["#.###", ".##.#", "##.##", ".#.#.", ".##.#"], "5"),
    (replicate 7 "#######", "196")
  ]

-- | The example barcodes from the Day 4 puzzle text, with the fewest
-- instructions that reprint each.
day4Part1 :: [(String, String)]
day4Part1 =
  [ ("rgbrgbrgbr", "3"),
    ("?rv", "2"),
    ("o??v???y", "5"),
    ("??bg?v??", "4"),
    ("??b?????", "1"),
    ("???", "1")
  ]

-- | The example document from part 2 of Day 4, which is one barcode once its
-- newlines are removed.
day4Part2 :: [String]
day4Part2 =
  [ "rro??",
    "?g",
    "?g???",
    "??r?????",
    "??g?",
    "??",
    "yy?v?o",
    "???v",
    "b?g??",
    "?y??v?or",
    "????r?o",
    "??",
    "?????",
    "?r??v?r"
  ]

-- | Part 1 of a day gives this answer on its worked example.
part1Example :: Int -> String -> TestTree
part1Example = example "part 1" part1

-- | Part 2 of a day gives this answer on its worked example.
part2Example :: Int -> String -> TestTree
part2Example = example "part 2" part2

example :: String -> (Solution -> String -> String) -> Int -> String -> TestTree
example name part day expected =
  testCase (name <> " example (" <> testInputPath day <> ")") $
    case Map.lookup day days of
      Nothing -> assertFailure ("day " <> show day <> " is not in the table in src/Days.hs")
      Just solution -> do
        text <- testInput day
        part solution text @?= expected
