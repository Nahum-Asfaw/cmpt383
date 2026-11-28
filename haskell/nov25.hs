data List a = Nil | Cons a (List a)
    deriving(Show, Eq)

-- first lst
first :: List a -> a
first Nil        = undefined
first (Cons x xs) = x

-- rest lst
rest :: List a -> List a
rest Nil         = undefined
rest (Cons x xs) = xs

-- len list
len :: List a -> Int
len Nil         = 0
len (Cons x xs) = 1 + len xs

-- mysum lst
mysum :: List Int -> Int
mysum Nil         = 0
mysum (Cons x xs) = x + mysum xs

-- mymap f lst
mymap :: (a -> b) -> List a -> List b
mymap f Nil = Nil
mymap f (Cons x xs) = Cons (f x) (mymap f xs)

-- toString lst
-- converts a list to a string in a simple way (could be improved)
toString :: Show a => List a -> String
toString Nil = "<nil>"
toString (Cons x xs) = (show x) ++ " " ++ toString xs

toList :: List a -> [a]
toList Nil = []
toList (Cons x xs) = x : (toList xs)

-- fromList
fromList :: [a] -> List a
fromList [] = Nil
fromList (x:xs) = Cons x (fromList xs)

-- filterList?????

-- foldrList op init lst
foldrList :: (a->b->b) ->b -> List a -> b
foldrList op init Nil = init
foldrList op init (Cons x xs) = x `op` (foldrList op init xs)