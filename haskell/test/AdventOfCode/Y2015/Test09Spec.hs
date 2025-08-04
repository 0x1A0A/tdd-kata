module AdventOfCode.Y2015.Test09Spec (spec) where

import AdventOfCode.Y2015.Day09 (buildGraph, graphList, look)
import qualified Data.Map as Map

import Test.Hspec

spec :: Spec
spec = describe "Advent of code day 8" $ do
    it "should be able to build a graph" $ do
        let g = buildGraph ["a to b = 1", "c to b = 3"] Map.empty
        look "a" g `shouldBe` [("b", 1)]
        look "b" g `shouldBe` [("c", 3), ("a", 1)]

    it "can turn graph into sorted list" $ do
        let g = buildGraph ["a to b = 1", "c to b = 3"] Map.empty
        let pathLength = map (\(_, xs) -> length xs) $ graphList g
        pathLength `shouldBe` [1, 1, 2]
