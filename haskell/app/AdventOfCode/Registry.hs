module AdventOfCode.Registry (lookupSolution) where

import AdventOfCode.Solution (Solution)
import AdventOfCode.Y2015.Day01 as Y2015D01
import AdventOfCode.Y2026.Day01 as Y2026D01
import AdventOfCode.Y2026.Day02 as Y2026D02
import AdventOfCode.Y2026.Day03 as Y2026D03
import AdventOfCode.Y2026.Day04 as Y2026D04
import qualified Data.Map as Map

solutions :: Map.Map (Int, Int) Solution
solutions =
    Map.fromList
        [ ((2015, 1), Y2015D01.solution)
        , ((2026, 1), Y2026D01.solution)
        , ((2026, 2), Y2026D02.solution)
        , ((2026, 3), Y2026D03.solution)
        , ((2026, 4), Y2026D04.solution)
        ]
  where

lookupSolution :: Int -> Int -> Maybe Solution
lookupSolution y d = Map.lookup (y, d) solutions
