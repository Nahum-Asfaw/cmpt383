-- Q1:
-- a) [30, 40, 50]
-- b) "lleksa"
-- c) [(1, 'x'), (2, 'y'), (3, 'z')]

-- Q2:
secondLast :: [a] -> a -- can assume > 1 elements
secondLast lst = (head . reverse . init) lst

-- Q3:
-- a) :: (Char, Bool, String)
-- b) :: a -> [a] -> [a]
-- c) :: a -> [a] -> [a]
-- d) :: (a -> Bool) -> [a] -> [a]

-- Q4:
-- treating a function that takes multiple values as a series
-- of functions that each take 1 value.
-- in haskell its like implicitly taking values
map' :: (a->b) -> [a] -> [b]
map' f = map f

filter' :: (a -> Bool) -> [a] -> [a]
filter' pred = filter pred

-- Q5:
letterGrade :: Int -> Char
letterGrade x | (x < 90) = 'B'
              | (x < 80) = 'C'
              | (x < 70) = 'D'
              | (x < 60) = 'F'
              | otherwise = 'A'

-- Q6:
myTW :: (a -> Bool) -> [a] -> [a]
myTW pred [] = []
myTW pred (x:xs) | (pred x) = (x : (myTW pred xs))
                 | otherwise = myTW pred xs

myDW :: (a -> Bool) -> [a] -> [a]
myDW pred [] = []
myDW pred (x:xs) | (pred x) = myDW pred xs
                 | otherwise = (x : (myDW pred xs))

-- Q7:
-- type error length returns an int on sum
-- sol'n: make a new length that returns a float

-- Q8:
addOne :: Num a => a -> a
addOne x = (+ 1) x

halves :: [Float] -> [Float]
halves lst = map (/2) lst

-- Q9:
-- lc, skipping

-- Q10:
-- lc, skipping

-- Q11:
-- ez, skipping

-- Q12:
-- ez, skipping

-- Q13:
allPos :: [Int] -> Bool
allPos [] = True
allPos lst = foldr (\x acc -> if (x < 0) then False else acc) True lst

-- Q14:
data Season = Spring | Summer | Fall | Winter
    deriving(Eq, Show)

-- rest is ez

-- Q15: ts not covered