module AdventOfCode.Y2026.Day04 (solution) where

import AdventOfCode.Solution (Solution (Solution))
import Data.List (find)
import qualified Data.List (elemIndex)
import Data.Maybe (fromMaybe, isJust)

type Pattern = [Maybe Int]

solution :: Solution
solution = Solution (show . sol1) (show . sol2)
  where
    sol1 = sum . (map find_min) . parse_input
    sol2 = sum . (map find_min) . parse_input . (filter (\c -> c /= '\n'))

instruction :: String
instruction = "roygbv"

cost :: Char -> Maybe Int
cost start = do
  i <- Data.List.elemIndex start instruction
  pure i

parse_input :: String -> [Pattern]
parse_input s = map value $ lines s
  where
    value ss = map cost ss

find_min :: Pattern -> Int
find_min source = length $ fromMaybe source pat
  where
    candidates = [p | len <- [1 .. (length source)], let p = take len source]
    pat = find (isJust . apply source) candidates

apply :: Pattern -> Pattern -> Maybe Pattern
apply source pat = do
  let len = length pat
  let (target, rest) = splitAt len source

  merged <- traverse (uncurry merge) $ zip target pat

  if null rest
    then pure pat
    else apply rest merged

merge :: Maybe Int -> Maybe Int -> Maybe (Maybe Int)
merge (Just a) (Just b)
  | a /= b = Nothing
merge (Just n) _ = Just $ Just n
merge _ (Just n) = Just $ Just n
merge _ _ = Just Nothing
