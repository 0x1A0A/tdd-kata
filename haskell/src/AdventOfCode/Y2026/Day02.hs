module AdventOfCode.Y2026.Day02 (solution) where

import AdventOfCode.Solution (Solution (Solution))
import Data.List (elemIndex, sortOn)
import Data.Ord (Down (Down))

solution :: Solution
solution = Solution (show . how_far 'r') (show . how_far 'r' . optimized 'r')

instruction :: String
instruction = "roygbv"

cost :: Char -> Char -> Maybe Int
cost start ops = do
    i <- elemIndex start instruction
    j <- elemIndex ops instruction
    let d = (j - i) `mod` 6
    pure (if d == 0 then 6 else d)

how_far :: Char -> String -> Int
how_far start (x : xs) = case cost start x of
    Just val -> val + how_far x xs
    _ -> how_far start xs
how_far _ [] = 0

optimized :: Char -> String -> String
optimized start s = sorted
  where
    cleaned = filter (`elem` instruction) s
    sorted = sortOn (Down . cost start) cleaned
