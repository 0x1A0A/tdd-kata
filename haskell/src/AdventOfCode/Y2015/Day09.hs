module AdventOfCode.Y2015.Day09 (buildGraph, look, graphList) where

import qualified Data.List as List
import Data.Map (Map)
import qualified Data.Map as Map
import Data.Maybe (isJust)
import GHC.Real (infinity)

type Key = String
type Value = (String, Int)

type Graph = Map Key [Value]

insert :: Key -> Value -> Graph -> Graph
insert k v m
    | Map.member k m = Map.adjust (v :) k m
    | otherwise = Map.insert k [v] m

look :: Key -> Graph -> [Value]
look k g = case Map.lookup k g of
    Just v -> v
    _ -> []

buildGraph :: [String] -> Graph -> Graph
buildGraph (x : xs) g = buildGraph xs $ buildGraphInternal x g
buildGraph [] g = g

buildGraphInternal :: String -> Graph -> Graph
buildGraphInternal s g = case parseLine s of
    Just (a, b, v) -> insert b (a, v) $ insert a (b, v) g
    _ -> g

parseLine :: String -> Maybe (Key, Key, Int)
parseLine s = case words s of
    [a, "to", b, "=", v] -> Just (a, b, read v)
    _ -> Nothing

findMinTravel :: Graph -> Int
findMinTravel g
    | isJust first = do
        0
    | otherwise = 0
  where
    sorted = graphList g
    first = List.uncons sorted

graphList :: Graph -> [(Key, [Value])]
graphList g = sorted
  where
    sorted = List.sortBy (\(_, as) (_, bs) -> compare (length as) (length bs)) $ Map.toList g
