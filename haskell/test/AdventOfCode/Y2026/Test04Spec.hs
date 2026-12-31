module AdventOfCode.Y2026.Test04Spec (spec) where

import AdventOfCode.Solution (Solution (..))
import AdventOfCode.Y2026.Day04 (solution)
import Test.Hspec

spec :: Spec
spec = describe "Advent Of Code Day 03" $ do
  describe "part 1" $ do
    it "should find min pattern" $ do
      part1
        solution
        ( unlines
            [ "?"
            ]
        )
        `shouldBe` "1"
      part1
        solution
        ( unlines
            [ "???"
            ]
        )
        `shouldBe` "1"
      part1
        solution
        ( unlines
            [ "rgbrgbrgbrgbrgb"
            ]
        )
        `shouldBe` "3"
      part1
        solution
        ( unlines
            [ "rgbrgbrgbrgbrgb",
              "?rv"
            ]
        )
        `shouldBe` "5"
  describe "part 2" $ do
    it "combine all lines and find min pattern" $ do
      part2
        solution
        ( unlines
            [ "rro??",
              "?g",
              "?g???",
              "??r?????",
              "??g?",
              "??",
              "yy?v?o",
              "???v",
              "b?g??",
              "?y??v?or",
              "????r?o",
              "??",
              "?????",
              "?r??v?r"
            ]
        )
        `shouldBe` "16"
