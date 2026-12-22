module Main (main) where

import AdventOfCode.Registry (lookupSolution)
import AdventOfCode.Solution
import System.Environment (getArgs)
import Text.Printf (printf)
import Text.Read (readMaybe)

main :: IO ()
main = do
    args <- getArgs
    case traverse readMaybe args of
        Just [y, d, p] | Just s <- lookupSolution y d -> do
            input <- readFile (printf "input.txt" )
            putStrLn $ (if p == (1 :: Int) then part1 else part2) s input
        _ -> putStrLn "usage: aoc <year> <day> <part>"
