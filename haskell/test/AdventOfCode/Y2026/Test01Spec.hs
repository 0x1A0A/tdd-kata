module AdventOfCode.Y2026.Test01Spec (spec) where

import AdventOfCode.Solution (Solution (..))
import AdventOfCode.Y2026.Day01
import Data.Map (Map, (!))
import qualified Data.Map as Map
import Test.Hspec

spec :: Spec
spec = describe "Advent of code 2026 day 1" $ do
    describe "parse input" $ do
        it "parse input to array of int ok" $ do
            parse_input "10\n20\n222\n" `shouldBe` [10, 20, 222]
        it "default to 0 if can't be integer" $ do
            parse_input "10\n2x0\n222\n" `shouldBe` [10, 0, 222]
    describe "count id" $ do
        it "count the same Id" $ do
            let result = build_set Map.empty [10, 10]
            result ! 10 `shouldBe` 2
    describe "day 01" $ do
        it "find highest common" $ do
            part1 solution "10\n22\n2\n2\n2\n3\n3\n5\n5\n5\n" `shouldBe` "30"

    describe "day 02" $ do
        it "find least common" $ do
            part2 solution "10\n22\n2\n2\n2\n3\n3\n5\n5\n5\n" `shouldBe` "660"
