module AdventOfCode.Y2026.Day03 (solution) where

import AdventOfCode.Solution (Solution (..))
import Data.List (tails)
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
    | (p@(_, c), q@(_, c')) <- pairs tree_list
    , c' > c
    , let corners = other_corners p q
    , fst corners `Set.member` trees
    , snd corners `Set.member` trees
    ]
  where
    tree_list = Set.toAscList trees

pairs :: [a] -> [(a, a)]
pairs xs = [(a, b) | (a : rest) <- tails xs, b <- rest]

other_corners :: Pos -> Pos -> (Pos, Pos)
other_corners (r, c) (r', c') = ((r + dx, c - dy), (r' + dx, c' - dy))
  where
    dy = r' - r
    dx = c' - c
