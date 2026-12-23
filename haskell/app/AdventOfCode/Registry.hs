module AdventOfCode.Registry (lookupSolution) where

import AdventOfCode.Solution (Solution)
import AdventOfCode.Y2015.Day01 as Y2015D01
import AdventOfCode.Y2026.Day01 as Y2026D01
import AdventOfCode.Y2026.Day02 as Y2026D02
import qualified Data.Map as Map

solutions :: Map.Map (Int, Int) Solution
solutions = Map.fromList [y201501, y202601, y202602]
  where
    y201501 = ((2015, 1), Y2015D01.solution)
    y202601 = ((2026, 1), Y2026D01.solution)
    y202602 = ((2026, 2), Y2026D02.solution)

lookupSolution :: Int -> Int -> Maybe Solution
lookupSolution y d = Map.lookup (y, d) solutions
