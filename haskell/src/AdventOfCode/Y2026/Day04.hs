module AdventOfCode.Y2026.Day04 (solution) where

import AdventOfCode.Solution (Solution (Solution))
import Data.List (find)
import qualified Data.List (elemIndex)
import Data.Maybe (fromJust, fromMaybe, isJust)

type Pattern = [Maybe Int]

solution :: Solution
solution = Solution (show . sol1) (show . sol2)
  where
    sol1 = foldr (+) 0 . (map find_min) . parse_input
    sol2 = foldr (+) 0 . (map find_min) . parse_input . (filter (\c -> c /= '\n'))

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
    patterns = [p | len <- [1 .. (length source)], let p = take len source]
    pat = find (\x -> isJust $ consume source x) patterns

consume :: Pattern -> Pattern -> Maybe Pattern
consume source pat = do
  let cmp = [val | (a, b) <- zip source pat, let val = merge a b]

  let applicable = all isJust cmp

  let len = length pat

  if not applicable
    then Nothing
    else
      if length pat /= length cmp
        then pure pat
        else consume (drop len source) $ map fromJust cmp
  where
    merge a b = case (a, b) of
      (Just aa, Just bb) | aa /= bb -> Nothing
      (Just n, _) -> Just $ Just n
      (_, Just n) -> Just $ Just n
      _ -> Just Nothing
