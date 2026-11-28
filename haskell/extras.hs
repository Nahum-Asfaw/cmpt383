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
