import Data.List

freq :: Int -> [Int] -> Int
freq n ls = 
  length(filter (\l -> l==n) ls)

noDuplicates [] = []
noDuplicates (x:xs) = if x `elem` xs then (noDuplicates xs) else (x:noDuplicates xs)

part1 = do
  input <- readFile "input"
  let ids = map read (lines$input)
  let sorted = sortBy (\a b -> compare (freq a ids) (freq b ids)) ids
  let final = reverse.noDuplicates$sorted
  putStrLn.show$ final!!0 * final!!1 * final!!2

part2 = do
  input <- readFile "input"
  let ids = map read (lines$input)
  let sorted = sortBy (\a b -> compare (freq a ids) (freq b ids)) ids
  let final = noDuplicates$sorted
  putStrLn.show$ final!!0 * final!!1 * final!!2

main = part2
