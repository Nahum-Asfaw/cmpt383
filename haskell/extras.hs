-- insertion sort
insert :: Ord a => a -> [a] -> [a]
insert i [] = [i]
insert i (x:xs) | (i > x)   = x : (insert i xs)
                | otherwise = i : (x:xs)

iSort :: Ord a => [a] -> [a]
-- construct an empty list first, then insert x into [],
iSort [] = []
iSort (x:xs) = insert x (iSort xs)

-- quicksort
quicksort :: Ord a => [a] -> [a]
quicksort [] = []
quicksort (x:xs) = (quicksort smalls) ++ [x] ++ (quicksort bigs)
                 where smalls = filter (<x) xs
                       bigs   = filter (>x) xs

-- pluralize -> add 's' to the end of the string if it doesn't end with 's'
pluralize :: String -> String
pluralize [] = 's' : []
pluralize lst | ((last lst) == 's') = lst
              | otherwise           = lst ++ ['s']

-- middle -> return the middle element
middle :: [a] -> [a]
middle []  = []
middle lst = ((drop 1) . (take ((length lst)-1))) lst

-- fst: first element of a tuple (x, y)
fst :: (a, b) -> a
fst (x, _) = x

-- snd: second element of a tuple (x, y)
snd :: (a, b) -> b
snd (_, y) = y

-- mytake n lst
mytake :: Int -> [a] -> [a]
mytake n [] = []
mytake n (x:xs) | (n > 0)   = x : (mytake (n-1) xs)
                | otherwise = []

-- mydrop
mydrop :: Int -> [a] -> [a]
mydrop n [] = []
mydrop n (x:xs) | (n > 0)   = (mydrop (n-1) xs)
                | otherwise = xs

-- selection sort
-- have a sorted section, and unsorted section of an array
-- iterate the cursor, and insert the new element into the sorted section
-- sSort sorted unsorted
sSort :: Ord a => [a] -> [a] -> [a]
sSort [] (x:xs)     = sSort [x] xs
sSort sorted []     = sorted
sSort sorted (x:xs) = sSort (insert x sorted) xs

selection_sort :: Ord a => [a] -> [a]
selection_sort [] = []
selection_sort lst = sSort [] lst

-------------------------------------------------------------------------------
--------------------------- FROM LECT ON NOV 25 -------------------------------
-------------------------------------------------------------------------------

data List a = Nil | Cons a (List a)
    deriving(Eq, Show)

firstL :: List a -> a
firstL Nil         = undefined
firstL (Cons x xs) = x

restL :: List a -> List a
restL Nil         = Nil
restL (Cons x xs) = xs

sumL :: List Int -> Int
sumL Nil         = 0
sumL (Cons x xs) = x + (sumL xs)

lenL :: List Int -> Int
lenL Nil         = 0
lenL (Cons x xs) = 1 + (sumL xs)

mapL :: (a -> b) -> List a -> List b
mapL pred Nil         = Nil
mapL pred (Cons x xs) = Cons (pred x) (mapL pred xs)

toString :: Show a => List a -> String
toString Nil         = "<nil>"
toString (Cons x xs) = (show x) ++ (toString xs)

toList :: List a -> [a]
toList Nil         = []
toList (Cons x xs) = x : (toList xs)

fromList :: [a] -> List a
fromList []     = Nil
fromList (x:xs) = Cons x (fromList xs)

filterL :: (a->Bool) -> List a -> List a
filterL pred Nil = Nil
filterL pred (Cons x xs) | (pred x)  = Cons x (filterL pred xs)
                         | otherwise = filterL pred xs

-- foldr op init lst
foldrL :: (a->b->b)->b->List a -> b
foldrL op init Nil = init
foldrL op init (Cons x xs) = x `op` (foldrL op init xs)
---------------------------------------------------------------------
------------------- MORE FROM example.hs ----------------------------
---------------------------------------------------------------------
id :: a -> a
id a = a

-- lambda inc
inc :: Int -> Int
inc = \x -> x + 1

plus :: Int -> Int -> Int
plus = \x y -> x + y

-- makeAdder
-- returns a function that adds n to its argument
makeAdder :: Int -> (Int->Int)
makeAdder n = (+n)

add4 = makeAdder 4

-- flip the yk what
flip :: (a -> b -> c) -> b -> a -> c
flip f x y = f y x

-- idr if ive done the following so Ill do them here:
-- takeWhile

-- dropWhile

-- foldr (right fold)

mytakeW :: (a->Bool) -> [a] -> [a]
mytakeW pred [] = []
mytakeW pred (x:xs) | (pred x)  = x : (mytakeW pred xs)
                    | otherwise = []

mydropW :: (a->Bool) -> [a] -> [a]
mydropW pred [] = []
mydropW pred (x:xs) | (pred x)  = mydropW pred xs
                    | otherwise = xs

-- myfoldr     op     init   lst   return
myfoldr :: (a->b->b) -> b -> [a] -> b
myfoldr op init [] = init
myfoldr op init (x:xs) = x `op` (myfoldr op init xs)

-- agree                   f         g      x  return
agree :: Eq a => Eq b => (a->b) -> (a->b)-> a-> Bool
agree f g x = (f x) == (g x)

-- all bit strings of length n, e.g., 
-- > bits 3
-- ["000","001","010","011","100","101","110","111"]

bits :: Int -> [String] -- Hopefully not on the quiz...
bits 0 = [[]]
bits n = map ('0':) bs ++ map ('1':) bs
       where bs = bits (n - 1)

range :: Int -> [Int]
range n = [0..(n-1)]

isPrime :: Int -> Bool
isPrime n = (n > 1) && (all nonDivisor candidates)
          where nonDivisor d = n `mod` d /= 0 -- != 0
                leqSquare d  = d * d <= n
                candidates   = takeWhile leqSquare [2..]

-- what it does: candidates is the list of numbers i s.t i^2 is less than n,
-- so if we called isPrime 11, candidates = [2, 3]
-- nonDivisor checks to see if a value i from candidates evenly divides into n, and returns
-- false if it does
-- so (all nonDivisor candidates) checks if all values from candidate don't evenly divide into n.
-- if so, n must be a prime number

-- remove_if pred lst removes elements from the list that satisfy the predicate
type Predicate a = a -> Bool
remove_if :: Predicate a -> [a] -> [a]
remove_if pred lst = filter (\x -> not (pred x)) lst
-- or
-- remove_if pred lst = filter (not . pred) lst

data Shape = Circle Float | Rect Float Float
    deriving (Eq, Show)

-- implementing area and circumference/perimiter
area :: Shape -> Float
area (Circle r) = pi * (r ^ 2)
area (Rect w h) = w * h

perim :: Shape -> Float
perim (Circle r) = 2 * pi * r
perim (Rect w h) = (2 * w) + (2 * h)
-------------------------------------------------------------------------------
------------------------  Chapter 4 Challenges  -------------------------------
-------------------------------------------------------------------------------
-- Challenge 1: outside lst
-- returns the first and last elements of lst
outside :: [a] -> (a, a)
outside [] = (error "outside: list must have 2 or more elements")
outside lst = ((head lst), (last lst))

-- Challenge 2: better pluralize
-- + if the string ends with y, make it "ies"
pluralize2 :: String -> String
pluralize2 lst | ((last lst) == 's') = lst 
               | ((last lst) == 'y') = (init lst) ++ "ies"
               | otherwise           = lst ++ "s"

-- Challenge 3: Heron's formula
-- calculates the area of a triangle given the lengths of its sides.
heron :: Float -> Float -> Float -> Float
heron a b c | (a < 0)   = (error "heron: a must be pos")
            | (b < 0)   = (error "heron: b must be pos")
            | (c < 0)   = (error "heron: c must be pos")
            | otherwise = sqrt (s*(s-a)*(s-b)*(s-c))
            where s = (1/2)*(a + b + c)

-- Challenge 4: Coin
coin :: Int -> String
coin n | (n == 1)   = "penny"
       | (n == 5)   = "nickel"
       | (n == 10)  = "dime"
       | (n == 25)  = "quarter"
       | (n == 100) = "loonie"
       | (n == 200) = "toonie"
       | otherwise  = (show n) ++ " is an unknown coin"

-- Challenge 5: short length
short_length :: Eq a => [a] -> Int
short_length []        = 0
short_length [x]       = 1
short_length [x, y]    = 2
short_length [x, y, z] = 3
short_length _         = -1
-- REMEMBER: FOR THESE TYPES OF Q's, YOU CAN CHECK LIST INDICIES AS DONE
-- ABOVE!!! P USEFULL

-- Challlenge 6: fourth powers with an operator section
h :: Int -> Int
h 1 = 1
h n | (n < 0)   = (error "h: n must be positive")
    | otherwise = ((^4) n) + (h (n-1))

-------------------------------------------------------------------------------
-------------------------  Chapter 6 Challenges  ------------------------------
-------------------------------------------------------------------------------
-- Challenge 1: Odd Factorial
odd_fact :: Int -> Int
odd_fact 0 = 1
odd_fact n | (odd n)   = n * (odd_fact (n-1))
           | otherwise = odd_fact (n-1)

-- Challenge 2: Recursive Counting
count :: Eq a => a -> [a] -> Int
count a [] = 0
count a (x:xs) | (a == x)  = 1 + (count a xs)
               | otherwise = (count a xs)

-- Challenge 3: Selection Sort funcs
-- From the haskell implementation of selection sort, 
ssort :: Ord a => [a] -> [a]
ssort [] = []
ssort xs = [m] ++ ssort (remove m xs)
           where m = mymin xs

-- implement remove m lst (remove the first occurence of m in lst) and mymin lst
-- (get the smallest element in lst)

-- remove m lst
remove :: Eq a => a -> [a] -> [a]
remove a [] = []
remove a (x:xs) | (x == a)  = xs
                | otherwise = x : (remove a xs)

-- mymin lst
-- do without a helper func
mymin :: Ord a => [a] -> a
mymin [x]    = x
mymin (x:xs) = if x < m then x else m 
               where m = mymin xs

-- Challenge 4: Unique Strings
-- is_unique lst
is_unique :: String -> Bool
is_unique [] = True
is_unique [x] = True
is_unique (x:y:xs) | (x == y)  = False
                   | otherwise = is_unique (y:xs)

uniquify :: String -> String
uniquify []  = []
uniquify [x] = [x]
uniquify (x:y:xs) | (x == y)  = uniquify (y:xs)
                  | otherwise = x : uniquify (y:xs)

-- Challenge _: Recursive Squares
sqr_sum :: Int -> Int
sqr_sum 0 = 0
sqr_sum n = (n^2) + (sqr_sum (n-1))

-------------------------------------------------------------------------------
-------------------------  Chapter 7 Challenges  ------------------------------
-------------------------------------------------------------------------------
-- Challenge 1: Double mapping
-- can use composition
doublemap :: (a->a) -> [a] -> [a]
doublemap f [] = []
doublemap f (x:xs) = ((f . f) x) : (doublemap f xs)

-- Challenge 2: rmv_if
rmv_if :: (a -> Bool) -> [a] -> [a]
rmv_if pred [] = []
rmv_if pred lst = (filter (not . pred)) lst

-- Challenge 3: none
-- recursion...
none :: (a->Bool) -> [a] -> Bool
none pred [] = True
none pred (x:xs) | (pred x)  = False
                 | otherwise = none pred xs

-- Challenge 4: counting with fold
fcount :: Int -> [Int] -> Int
fcount n lst = foldr (\x acc -> if x==n then (1 + acc) else acc) 0 lst
