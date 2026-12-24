module AdventOfCode.Y2026.Test02Spec (spec) where

import AdventOfCode.Solution (Solution (..))
import AdventOfCode.Y2026.Day02
import Test.Hspec

spec :: Spec
spec = describe "Advent of Code 2026 Day 2" $ do
    describe "part 1" $ do
        it "should calulate robot walk distance" $ do
            part1 solution "vvvvvv" `shouldBe` "35"
            part1 solution "roygbv" `shouldBe` "11"
            part1 solution "vbgyor" `shouldBe` "30"

        it "strip input and work correctly" $ do
            part1 solution "vvvvvv\n" `shouldBe` "35"
    describe "part 2" $ do
        it "should calulate maximum distance" $ do
            part2 solution "vvvvvv" `shouldBe` "35"
            part2 solution "vrvbvg" `shouldBe` "33"
            part2 solution "roygbvroygbvroygbv" `shouldBe` "103"
