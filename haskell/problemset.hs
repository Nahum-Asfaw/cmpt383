-- Q1: > take 3 (drop 2 [10, 20, 30, 40, 50, 60])
-- [30, 40, 50]. Reason: drop 2 drops the first 2, => [30, 40, 50, 60],
-- and take 3 takes the first 3, so [30, 40, 50]
-- > reverse (tail "haskell")
-- "lleksa". Reason: tail = drop 1, so "askell", and reverse reverses that.
-- > zip [1, 2, 3] "x y z" 
-- idk... p sure its an error since they have to be of the same type.
-- WRONG!!!

-- Q1: SOLNS:
-- > take 3 (drop 2 [10, 20, 30, 40, 50, 60])
-- [30, 40, 50]
-- > reverse (tail "haskell")
-- "llesksa"
-- zip [1, 2, 3] "x y z"
-- [(1, 'x'), (2, ' '), (3, 'y')]

-- Q2:
secondLast :: [a] -> a
secondLast lst = head (drop 1 (reverse lst))

-- Q3:
-- a) :: (Char->Bool->String)
-- b) :: a -> [a] -> [a]
-- c) assuming it is x : y, :: a->[a]
-- d) :: (a-> Bool) -> [a] -> [a]

-- Q3 SOLNS:
-- a) (Char, Bool, String)
-- b) a -> [a] -> [a]
-- c) a -> [a] -> [a]
-- d) (a->Bool) -> [a] -> [a]

-- Q4:
-- "The idea of currying is to treat a function that takes more than one
-- input as a series of functions that take 1 input each" -> 
-- let over lambda.

-- cmap
cmap' :: (a->b)->([a]->[b]) -- curried?? ig so
cmap' f []     = []
cmap' f (x:xs) = (f x) : (cmap' f xs)

-- cfilter
cfilter' :: (a->Bool)->([a]->[a])
cfilter' f [] = []
cfilter' f (x:xs) | (f x)     = x : (cfilter' f xs)
                  | otherwise = (cfilter' f xs)

-- Q5:
-- Assumption: Input x is always 100 <= x <= 0
letterGrade :: Int -> Char
letterGrade score | score < 60 = 'F'
                  | score < 70 = 'D'
                  | score < 80 = 'C'
                  | score < 90 = 'B'
                  | otherwise  = 'A'

-- Q6:
-- mytakewhile
myTW :: (a->Bool) -> [a] -> [a]
myTW f [] = []
myTW f (x:xs) | (f x)     = x : (myTW f xs)
              | otherwise = []

-- mydropwhile
myDW :: (a->Bool) -> [a] -> [a]
myDW f [] = []
myDW f (x:xs) | (f x)     = myDW f xs
              | otherwise = (x:xs)
    
-- Q7:
-- type issues. sum returns a float, length returns an int
-- Sol'n: do it yourself

-- needs a helper of type [float] -> float
mylen :: [Float] -> Float
mylen [] = 0
mylen (x:xs) = 1 + (mylen xs)

avg :: [Float] -> Float
avg lst = (sum lst) / (mylen lst)

-- Q8: 
addOne :: [Int] -> [Int]
addOne lst = map (+1) lst 

haves :: [Float] -> [Float]
haves lst = map (/2) lst

-- Q9: Not Covered, since its an lc question

-- Q10: Not Covered!

-- Q11:
myPower :: Int->Int->Int
myPower base 0 = 1
myPower base n = base * (myPower base (n - 1))

-- Q12:
-- f (g x)
sumSquaresOdd :: [Int] -> Int
sumSquaresOdd = sum . map (^2) . filter odd -- input is implied, not declared

-- Q13:
-- folding to a bool
allPos :: [Int] -> Bool
allPos lst = foldr (\x acc -> x > 0 && acc) True lst

-- Q14:
data Season = Spring | Summer | Fall | Winter
    deriving(Eq, Show)

nextS :: Season -> Season
nextS Spring = Summer
nextS Summer = Fall
nextS Fall   = Winter
nextS Winter = Spring

-- Q15: Probly not on the quiz
-- Gemini:
letterF :: String -> [(Char, Int)]
letterF str = [(c, count c) | c <- ['a'..'z']]
    where
    count ch = length [x | x <- str, x == ch]

-- After this do practice.hs