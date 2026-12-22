module AdventOfCode.Y2015.Day01 (part1, part2, solution) where

import AdventOfCode.Solution (Solution (Solution))

value :: Char -> Int
value c = if c == '(' then 1 else -1

part1 :: String -> Int
part1 s = sum (map value s)

part2 :: String -> Int
part2 s = internal 0 0 (map value s)

internal :: Int -> Int -> [Int] -> Int
internal n (-1) _ = n
internal _ _ [] = 0
internal n f (x : xs) = internal (n + 1) (f + x) xs

solution :: Solution
solution = Solution (show . part1) (show . part2)
