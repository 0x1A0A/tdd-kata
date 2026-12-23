module AdventOfCode.Registry (lookupSolution) where

import AdventOfCode.Solution (Solution)
import AdventOfCode.Y2015.Day01 as Y2015D01
import AdventOfCode.Y2026.Day01 as Y2026D01
import qualified Data.Map as Map

solutions :: Map.Map (Int, Int) Solution
solutions = Map.fromList [((2015, 1), Y2015D01.solution), ((2026, 1), Y2026D01.solution)]

lookupSolution :: Int -> Int -> Maybe Solution
lookupSolution y d = Map.lookup (y, d) solutions
