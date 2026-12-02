-- 1) 
-- a) (Char, [Bool], String)
-- b) (a->a)->a->a
-- c) String -> [Bool]
-- d) [a] -> [a]
-- e) [a] -> a -> [a]

-- 2)
-- a) 4
-- b) 8
-- c) [2, 3, 4]
-- d) 49
-- e) [11, 22]

-- 3) Needs Eq a => ... in the type sig.
sameEnds :: Eq a => [a] -> Bool
sameEnds []  = False
sameEnds [x] = True
sameEnds lst = head lst == last lst

-- 4) x - y should be (x-y) in the if statment and as passed to negate.
absDiff :: Int -> Int -> Int
absDiff x y = if (x - y) < 0 then negate (x - y) else (x - y)

-- 5)
inRange :: Ord a => a -> a -> a -> Bool
inRange lo hi x = x >= lo && x <= hi

isCharDigit:: Char -> Bool
isCharDigit = inRange '0' '9'

-- 6)
-- [('h' : 'i' : []) , ('l' : 'o' : [])]

-- 7)
startsWithVowel :: String -> Bool
startsWithVowel ('a':xs) = True
startsWithVowel ('e':xs) = True
startsWithVowel ('i':xs) = True
startsWithVowel ('o':xs) = True
startsWithVowel ('u':xs) = True
startsWithVowel (_:xs)   = False

-- 8)
bmiCat :: Double -> Double -> String
bmiCat w h | (w < 1) || (h < 1) = (error "invalid weight/height")
        | (w/ (h^2)) < 18.5     = "Underweight"
        | (w/ (h^2)) < 25.0     = "Normal"
        | (w/ (h^2)) < 30.0     = "Overweight"
        | (w/ (h^2)) > 30.0     = "Obese"

-- 9)
altSum :: Num a => [a] -> a
altSum [] = 0
altSum (x:y:xs) = (x - y) + (altSum (y:xs))

-- 10)
packDups :: Eq a => [a] -> [[a]]
packDups []  = []
packDups (x:xs) = (x : (takeWhile (\y -> x == y) xs)) : (packDups (dropWhile (\y -> x == y) xs))

-- 11)
interLeave :: [a] -> [a] -> [a]
interLeave [] l_b = []
interLeave l_a [] = []
interLeave (a:as) (b:bs) = a : b : (interLeave as bs)

-- 12) a)
addTen :: Int -> Int
addTen n = (+10) n
-- b)
reciprocal :: Float -> Float
reciprocal n = (/n) 1 
-- c)
isPos :: Int -> Bool
isPos n = (>0) n

-- 13)
dropEveryNth :: Int -> [a] -> [a]
dropEveryNth n [] = []
dropEveryNth n lst = (take (n-1) lst) ++ (dropEveryNth n (drop n lst))

-- 14)
countMatches :: Eq a => a -> [a] -> Int
countMatches x lst = foldr (\y acc -> if y == x then (acc + 1) else acc) 0 lst

-- 15)
digitsToInt :: [Int] -> Int
digitsToInt lst = foldl (\x acc -> (x * 10) + acc) 0 lst

-- 16)
sumLengthsOfLongWords :: [String] -> Int
sumLengthsOfLongWords lst = (sum . (map (length)) . (filter ((>4) . length))) lst

-- 17)
f :: Int -> Int
f 0 = 1
f 1 = 1
f x = f (x-1) + f (x-2)

fibs :: [Int]
fibs = map f [0..]

-- 18)
data Expr = Val Int | Add Expr Expr | Mul Expr Expr
  deriving(Eq, Show)

eval :: Expr -> Int
eval (Val a)   = a
eval (Add a b) = (eval a) + (eval b)
eval (Mul a b) = (eval a) * (eval b)

-- 19)
data Nat = Zero | Succ Nat 
  deriving (Eq, Show)

addNat :: Nat -> Nat -> Nat
addNat Zero _ = Zero
addNat _ Zero = Zero
addNat a b = 