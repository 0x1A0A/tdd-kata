module AdventOfCode.Y2026.Day03 (solution) where

import AdventOfCode.Solution (Solution (..))
import Data.Set (Set)
import qualified Data.Set as Set

solution :: Solution
solution =
    Solution
        (show . square aligned_axis . parse_tree)
        (show . square (const True) . parse_tree)
  where
    square keep = length . filter keep . find_square
    aligned_axis ((a, _), (b, _)) = a == b

type Pos = (Int, Int)
type Forest = Set Pos

parse_tree :: String -> Forest
parse_tree s =
    Set.fromList
        [ (r, c)
        | (r, line) <- zip [0 ..] (lines s)
        , (c, ch) <- zip [0 ..] line
        , ch == '#'
        ]

find_square :: Forest -> [(Pos, Pos)]
find_square trees =
    [ (p, q)
    | p@(r, c) <- tree_list
    , q@(r', c') <- tree_list
    , r' >= r
    , c' > c
    , let dx = c' - c
    , let dy = r' - r
    , (r + dx, c - dy) `Set.member` trees
    , (r' + dx, c' - dy) `Set.member` trees
    ]
  where
    tree_list = Set.toList trees
