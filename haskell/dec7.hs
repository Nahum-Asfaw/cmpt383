import Test.QuickCheck

-- bindlist :: [a] -> (a-> [b]) -> [b]
-- a = [1, 2, 3] , h  = Int -> [Int]
-- e.g., h x = [x, x]

-- bindlist [1, 2, 3] h
-- >[[1, 1], [2, 2], [3, 3]]
-- then concat [[1, 1], [2, 2], [3, 3]]
-- > [1, 1, 2, 2, 3, 3]

bindlist :: [a] -> (a -> [b]) -> [b]
bindlist lst f = (concat . (map f))  lst
            -- or concat (map f lst)

myfilter :: (a -> Bool) -> [a] -> [a]
myfilter pred lst = bindlist lst (\x -> if (pred x) then [x] else [] )

-- e.g., 
-- myfilter even [1, 2, 3]
-- bindlist [1, 2, 3] (\x -> if (even x) then [x] else [])
-- concat (map (\x -> if (even x) then [x] else []) [1, 2, 3])
-- concat [[], [2], []]
-- [2]

-- WRITE REGULAR MAP, mymap, WITH BINDLIST
-- tbd

-- bindmaybe :: Maybe a -> (a -> Maybe b) -> Maybe b
bindmaybe :: Maybe a -> (a -> Maybe b) -> Maybe b
bindmaybe Nothing _ = Nothing
bindmaybe (Just a) f = f a

-- e.g.,
-- bindmaybe (Just 3) (\x -> Just (2 * x))
-- > Just 6
-- bindmaybe Nothing (\x -> Just (2 * x))
-- > Nothing

-- look at addMaybe in bind_examples.hs
-- ================================================================
-- ================================================================
-- sort :: [Int] -> [Int]
-- Properties of sort:
-- sort [] == []
-- Idempotent law:
-- f (f x) == f x
-- sort (sort lst) == sort lst

-- sort (reverse lst) == sort lst
-- sort [1..n] == [1..n]
-- length lst == length (sort lst)


quicksortGood :: Ord a => [a] -> [a]
quicksortGood [] = []
quicksortGood (pivot:rest) = (quicksortGood smalls) ++ [pivot] ++ (quicksortGood bigs)
                              where smalls = filter (<=pivot) rest
                                    bigs   = filter (>pivot) rest
                                
p_qs1 :: [Int] -> Bool                                
p_qs1 = quicksort (quicksort lst) == quicksort lst

-- sorting a list, or its reverse, returns the same result
p_qs2 :: [Int] -> Bool
p_qs2 lst = quicksort lst == quicksort (reverse lst)

-- sorting [1,2,..n] returns the same list
p_qs3 :: Int -> Bool
p_qs3 n = quicksort [1..n] == [1..n]

-- sorting doesn't change the length of a list
p_qs4 :: [Int] -> Bool
p_qs4 lst = length lst == length (quicksort lst)

runTests = do
  quickCheck p_qs1
  quickCheck p_qs2
  quickCheck p_qs3
  quickCheck p_qs4

quicksortBuggy :: Ord a => [a] -> [a]
quicksortBuggy []     = []
quicksortBuggy (x:xs) = smalls ++ [x] ++ bigs
                      where smalls = quicksortBuggy [n | n <- xs, n < x] -- oops
                            bigs   = quicksortBuggy [n | n <- xs, n > x]

quicksort = quicksortBuggy

mylast :: [a] -> a
-- mylast "cat" -> 't'
-- mylast [1, 2, 3] -> 3
-- mylast (a ++ b) == mylast b
--      a /= [], b /= []
-- mylast (reverse lst) == head lst
--                lst /= []
-- mylast (map f lst) == f (last lst)
--                lst /= []
-- mylast [] == ?
-- mylast [x] == x
-- mylast (tail lst) = last lst
--         tail lst /= []
--              lst /= []