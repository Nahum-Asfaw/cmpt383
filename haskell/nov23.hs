import System.Console.Terminfo.Color (Color(Green))
-- type for sort lst
-- sort :: Ord a => [a] -> [a]

-- Write a function insert x L that inserts x into the correct pos
-- in the sorted list L.
-- e.g., insert 5 [1, 2, 4, 6, 7] 
-- [1, 2, 4, 5, 6, 7]
-- insert :: Ord a => a -> [a] -> [a]

insert :: Ord a => a -> [a] -> [a]
insert x []     = [x]
insert x (y:ys) | x < y     = x : y : ys
                | otherwise = y : (insert x ys)

-- Implement insertion_sort lst that sorts lists using insertion
-- use basic recursion and no higher-order functions
-- take first element, insert into rest?

isort :: Ord a => [a] -> [a]
isort []       = []
isort (y:ys)   = insert y (isort ys)

-- without recursion
isort' :: Ord a => [a] -> [a]
isort' lst = foldr insert [] lst

-- Implement selection_sort lst:
-- TBD

-- Implement agree,
-- agree f g x == (f x) == (g x)
--           f                  g       x
agree :: Eq b => (a -> b)-> (a -> b) -> a -> Bool 
agree f g x = (f x) == (g x)

check :: Ord a => [a] -> Bool
check = agree isort isort' 

-- Implement quicksort
qsort :: Ord a     => [a] -> [a]
qsort []           = []
qsort (pivot:rest) = (qsort smalls) ++ [pivot]  ++ (qsort bigs)
                   where smalls = filter (<=pivot) rest
                         bigs   = filter(>pivot)   rest

-- all bit strings of length n
bits :: Int -> [String]
bits 0 = [[]]
bits n = map ('0':) bs ++ map ('1':) bs
       where bs = bits (n - 1)

-- range ...
range :: Int -> [Int]
range n = take n [0..]
--
-- or range n = [0..n-1] ??
range2 :: Int -> [Int]
range2 n = [0..(n-1)]

-- Prime numbers...
isPrime :: Int->Bool
isPrime n = n > 1 && all nonDivisor candidates
          where nonDivisor d = n `mod` d /= 0
                leqSquare d = d * d <= n
                candidates = takeWhile leqSquare [2..]
            
primes = filter isPrime [2..]

-- idea: if all the numbers from 2 up to and including the square root of n
-- don't divide evenly into n, then n must be a prime

-- hb all prime # < 100??
-- takeWhile (<100) primes
-- hb the 100th prime??
-- primes !! 100 -- i.e., the number at location 100 of prime

type Predicate a = a -> Bool
remove_if :: Predicate a-> [a] -> [a]
remove_if pred = filter (not . pred) -- returns new function that is not . pred, i.e., not the predicate function

data Light = Red | Yellow | Green -- enumerated types
  deriving (Eq, Show)
 
-- ex:
{-
change :: Light -> Light
change Red    = Green
change Yellow = Red
change Green  = Yellow
-}

-- ????

data Shape = Circle Float | Rect Float Float
  deriving Show

area :: Shape->Float
area (Circle r) = pi * r ^ 2
area (Rect w h) = w * h

-- Utility of Nothing:
first :: [a]->a
first = head

safeFirst :: [a] -> Maybe a
safeFirst []    = Nothing
safeFirst (x:_) = Just x

safeMin :: Ord a => [a] -> Maybe a
safeMin [] = Nothing
safeMin lst = Just (minimum lst)

add :: Maybe Int -> Maybe Int -> Maybe Int
add Nothing Nothing   = Nothing
add Nothing (Just n)  = Nothing
add (Just m) Nothing  = Nothing
add (Just m) (Just n) = (Just (m + n))

