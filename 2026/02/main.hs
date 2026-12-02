input = "input"

next 'r' = 'o'
next 'o' = 'y'
next 'y' = 'g'
next 'g' = 'b'
next 'b' = 'v'
next 'v' = 'r'

distance a b | a == '\n'   = 0
             | b == '\n'   = 0
             | a == b      = 6
             | next a == b = 1
             | otherwise   = (next a) `distance` b + 1

totdist (a:b:cs) = a `distance` b + totdist (b:cs)
totdist (b:cs)   = 0

program = readFile input

part1 = do
  p <- program
  return$ totdist ('r':p)
