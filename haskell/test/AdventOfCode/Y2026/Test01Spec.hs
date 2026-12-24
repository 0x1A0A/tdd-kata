module AdventOfCode.Y2026.Test01Spec (spec) where

import AdventOfCode.Solution (Solution (..))
import AdventOfCode.Y2026.Day01
import Test.Hspec

spec :: Spec
spec = describe "Advent of code 2026 day 1" $ do
    describe "parse input" $ do
        it "parse input to array of int ok" $ do
            parse_input "10\n20\n222\n" `shouldBe` [10, 20, 222]
        it "skip unparse able" $ do
            parse_input "10\n2x0\n222\n" `shouldBe` [10, 222]
    describe "day 01" $ do
        it "find highest common" $ do
            part1 solution "10\n22\n2\n2\n2\n3\n3\n5\n5\n5\n" `shouldBe` "30"

    describe "day 02" $ do
        it "find least common" $ do
            part2 solution "10\n22\n2\n2\n2\n3\n3\n5\n5\n5\n" `shouldBe` "660"
