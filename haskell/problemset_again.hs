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

-- 7)
-- x / y needs x, y to be a float, and returns a float
-- also length returns an int, so need length to be [a] -> Float

-- 8)
addOne :: Int -> Int
addOne x = (+1) x

halves :: [Float] -> [Float]
halves lst = map (/2) lst

-- 9) lc

-- 10) lc

-- 11)
mypow :: Int -> Int -> Int
mypow _ 0     = 1
mypow base ex = base * (mypow base (ex - 1))

-- 12)
sumSquaresOdd :: [Int] -> Int
sumSquaresOdd lst = (sum . (map (*2)) . (filter odd)) lst

-- 13)
allPos :: [Int] -> Bool
allPos lst = foldr (\x acc -> if (x > 0) then acc else False) True lst

-- 14)
data Season = Spring | Summer | Fall | Winter
     deriving(Eq, Show)

-- ...

-- 15) lc