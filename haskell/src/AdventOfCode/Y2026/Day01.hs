module AdventOfCode.Y2026.Day01 (solution, parse_input) where

import AdventOfCode.Solution (Solution (Solution))
import Data.List (sortOn)
import Data.Map (Map)
import qualified Data.Map as Map
import Data.Maybe (mapMaybe)
import Data.Ord (Down (Down))
import Text.Read (readMaybe)

type Id = Int
type Count = Map Id Int

solution :: Solution
solution =
    Solution
        (show . product . top_by (Down . snd) 3 . parse_input)
        (show . product . top_by snd 3 . parse_input)
  where
    top_by key n = take n . map fst . sortOn key . Map.toList . freq

parse_input :: String -> [Id]
parse_input = mapMaybe readMaybe . words

freq :: [Id] -> Count
freq xs = Map.fromListWith (+) [(x, 1) | x <- xs]
