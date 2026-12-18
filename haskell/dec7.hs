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

quicksortBad :: Ord a => [a] -> [a]
quicksortBad [] = []
quicksortBad (pivot:rest) = (quicksortBad smalls) ++ [pivot] ++ (quicksortBad bigs)
                              where smalls = filter (<pivot) rest -- BUG: should be (<= pivot)
                                    bigs   = filter (>pivot) rest

quicksort = quicksortBad

-- sorting a list, or its reverse, returns the same result
prop_qs1 :: [Int] -> Bool
prop_qs1 lst = quicksort (quicksort lst) == quicksort lst

prop_qs2 :: [Int] -> Bool
prop_qs2 lst = quicksort (reverse lst) == quicksort lst

-- sorting [1..n] returns the same list
prop_qs3 :: Int -> Bool
prop_qs3 n = quicksort [1..n] == [1..n]

-- sorting doesn't change the length of a list
prop_qs4 :: [Int] -> Bool
prop_qs4 lst = length (quicksort lst) == length lst


runTests = do
      quickCheck prop_qs1
      quickCheck prop_qs2
      quickCheck prop_qs3
      quickCheck prop_qs4

