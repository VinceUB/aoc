import Data.List
import Data.Typeable

inputfile = "input"

numbers :: IO [Int]
numbers = (readFile inputfile >>= (return.(map (\x -> read x)).lines))

freqof :: Int -> [Int] -> Int
freqof x ls= length$filter (x==) ls

nodups [] = []
nodups (x:xs) | x `elem` xs = nodups xs
              |  otherwise  = x:nodups xs

freqlist :: [Int] -> [(Int,Int)]
freqlist ls = map (\x -> (x, freqof x ls)) (nodups ls)

sortByFreq ls = map fst $ sortBy (\(_,a) (_,b) -> compare a b) $ freqlist ls

part1 = do
    ns <- numbers
    return$ product.(take 3).reverse.sortByFreq $ ns

part2 = do
    ns <- numbers
    return$ product.(take 3).sortByFreq $ ns

main = return ()
