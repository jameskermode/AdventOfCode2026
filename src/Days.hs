-- | The table of implemented days. Add one line per new day.
-- Day 0 is the warm-up.
module Days (days) where

import AoC (Solution)
import Data.Map.Strict (Map)
import Data.Map.Strict qualified as Map
import Day01 qualified
import Day02 qualified
import Day03 qualified
import Day04 qualified
import Day05 qualified
import Day06 qualified
import WarmUp qualified

days :: Map Int Solution
days =
  Map.fromList
    [ (0, WarmUp.solution),
      (1, Day01.solution),
      (2, Day02.solution),
      (3, Day03.solution),
      (4, Day04.solution),
      (5, Day05.solution),
      (6, Day06.solution)
    ]
