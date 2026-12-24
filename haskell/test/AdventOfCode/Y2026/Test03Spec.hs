module AdventOfCode.Y2026.Test03Spec (spec) where

import AdventOfCode.Solution (Solution (..))
import AdventOfCode.Y2026.Day03 (solution)
import Test.Hspec

spec :: Spec
spec = describe "Advent Of Code Day 03" $ do
    describe "part 1" $ do
        it "should count square" $ do
            part1 solution "..\n.." `shouldBe` "0"
            part1 solution "##\n##" `shouldBe` "1"
            part1 solution "###\n###\n###" `shouldBe` "5"
    describe "part 2" $ do
        it "should count normal square" $ do
            part2 solution "..\n.." `shouldBe` "0"
            part2 solution "##\n##" `shouldBe` "1"
        it "should count square diagonal" $ do
            part2
                solution
                ( unlines
                    [ ".#..."
                    , "....#"
                    , "....."
                    , "#...."
                    , "...#."
                    ]
                )
                `shouldBe` "1"
            part2
                solution
                ( unlines
                    [ "..#...."
                    , "....#.."
                    , ".#....#"
                    , "...#..."
                    , "#....#."
                    , "..#...."
                    , "....#.."
                    ]
                )
                `shouldBe` "6"
        it "should count all square" $ do
            part2 solution "###\n###\n###" `shouldBe` "6"
            part2
                solution
                ( unlines
                    [ "#######"
                    , "#######"
                    , "#######"
                    , "#######"
                    , "#######"
                    , "#######"
                    , "#######"
                    ]
                )
                `shouldBe` "196"
