module AdventOfCode.Y2026.Day02 (solution) where

import AdventOfCode.Solution (Solution (Solution))
import Data.List (sortOn)
import Data.Map (Map, (!))
import qualified Data.Map as Map
import Data.Ord (Down (Down))

solution :: Solution
solution = Solution (show . how_far 'r') (show . how_far 'r' . optimized 'r')

work_table :: Map Char (Map Char Int)
work_table = Map.fromList [r, o, y, g, b, v]
  where
    r = ('r', Map.fromList [('r', 6), ('o', 1), ('y', 2), ('g', 3), ('b', 4), ('v', 5)])
    o = ('o', Map.fromList [('r', 5), ('o', 6), ('y', 1), ('g', 2), ('b', 3), ('v', 4)])
    y = ('y', Map.fromList [('r', 4), ('o', 5), ('y', 6), ('g', 1), ('b', 2), ('v', 3)])
    g = ('g', Map.fromList [('r', 3), ('o', 4), ('y', 5), ('g', 6), ('b', 1), ('v', 2)])
    b = ('b', Map.fromList [('r', 2), ('o', 3), ('y', 4), ('g', 5), ('b', 6), ('v', 1)])
    v = ('v', Map.fromList [('r', 1), ('o', 2), ('y', 3), ('g', 4), ('b', 5), ('v', 6)])

how_far :: Char -> String -> Int
how_far start (x : xs) = if is_not_member start || is_not_member x then (how_far start xs) else (+) ((work_table ! start) ! x) (how_far x xs)
  where
    is_not_member k = Map.notMember k work_table
how_far _ [] = 0

optimized :: Char -> String -> String
optimized start s = map fst sorted
  where
    find_default = Map.findWithDefault 0
    gain = map (\c -> (c, c `find_default` (work_table ! start))) s
    sorted = sortOn (Down . snd) gain
