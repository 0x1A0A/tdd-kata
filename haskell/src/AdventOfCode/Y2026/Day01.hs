module AdventOfCode.Y2026.Day01 (solution, parse_input, build_set) where

import AdventOfCode.Solution (Solution (Solution))
import Data.List (sortOn)
import Data.Map (Map)
import qualified Data.Map as Map
import Data.Maybe (fromMaybe)
import Data.Ord (Down (Down))
import Text.Read (readMaybe)

type Id = Int
type Count = Map Id Int

solution :: Solution
solution = Solution (show . (foldr (*) 1) . solution_1 3 . parse_input) (show . (foldr (*) 1) . solution_2 3 . parse_input)

solution_1 :: Int -> ([Id] -> [Id])
solution_1 n = (take n) . (map fst) . (sortOn (Down . snd)) . (Map.toList) . (build_set Map.empty)

solution_2 :: Int -> [Id] -> [Id]
solution_2 n = (take n) . (map fst) . (sortOn snd) . (Map.toList) . (build_set Map.empty)

parse_input :: String -> [Id]
parse_input s = map ((fromMaybe 0) . readMaybe) $ words s

build_set :: Count -> [Id] -> Count
build_set ids (x : xs) = build_set (Map.alter countup x ids) xs
  where
    countup c = case c of
        Just n -> Just (n + 1)
        _ -> Just 1
build_set c [] = c
