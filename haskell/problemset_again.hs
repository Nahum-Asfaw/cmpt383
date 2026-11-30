-- 1) 
-- a) [30, 40, 50]
-- b) "lleksa"
-- c) [(1, 'z'), (2, 'y'), (3, 'z')]

-- 2)
secondLast :: [a] -> a
secondLast lst = (head . (drop 1) . reverse) lst

-- 3)
-- a) (Char, Bool, String)
-- b) a -> [a] -> [a]
-- c) a -> [a] -> [a]
-- d) (a->Bool)->[a]->[a]

-- 4)
-- Take a function to be a sequence of functions, where input is
-- not explicitly stated.
map_double :: [Float] -> [Float]
map_double = map (*2)

filter_evens :: [Int] -> [Int]
filter_evens = (filter even)

-- 5)
lG :: Int -> String
lG n | (n < 60)  = "F"
     | (n < 70)  = "C"
     | (n < 80)  = "B"
     | (n < 90)  = "A"
     | otherwise = "idk"

-- 6)
myTW :: (a->Bool) -> [a] -> [a]
myTW pred []     = []
myTW pred (x:xs) | (pred x)  = x : (myTW pred xs)
                 | otherwise = []

-- ...