-- This idiot forgot to push his answer to part1 to github:(
import Data.Map (Map, fromList, insert, (!), toList, filter, adjust)
import Data.Foldable (maximumBy)

next 'r' = 'o'
next 'o' = 'y'
next 'y' = 'g'
next 'g' = 'b'
next 'b' = 'v'
next 'v' = 'r'

distance a b | a == '\n' || b == '\n' = 0
             | (next a) == b = 1
             | a == b        = 6
             | otherwise     = 1 + next a `distance` b

part1 [_] = 0
part1 (a:b:cs) = part1 (b:cs) + a `distance` b


colours :: String -> Map Char Int
colours [] = fromList$ (\x -> (x, 0)) `map` "roygbv"
colours (c:input) = insert c ((colours input) ! c + 1) (colours input)

availableColours :: Map Char Int -> [Char]
availableColours state = map fst $ toList ( Data.Map.filter (>0) state )

furthest c state = maximumBy dCompare (availableColours state)
   where dCompare a b = compare (distance c a) (distance c b)


part2 :: Char -> Map Char Int -> [Char]
part2 c m | m == (colours []) = []
          | otherwise         = f : (part2 f (adjust (subtract 1) f m))
                                where f = c `furthest` m

part2fr input = part1 $ part2 'r' (colours ('r':input))
 
main = return ()
