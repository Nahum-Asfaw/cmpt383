-- When you run haskell it automatically loads a standard set of basic functions called the standard
-- prelude. You can replace this, but we won't do that in this course.

-- Some Standard Functions
-- Here are a few standard haskell functions:
-- head lst returns the frist element of list lst:
-- > head [3, 2, 1]
-- 3

-- tail lst returns a list that is the same as lst, except the first element is removed:
-- tail [3, 2, 1]
-- [2, 1]

-- last lst returns the last element of a list:
-- last [9, 1, 4]
-- 4

-- length []
-- 0
-- length [2, 0, 0]
-- 3

-- lst !! n returns the item at location n of lst:
-- [8, 3, 5] !! 0
-- 8

-- take n lst returns a list of the first n elements of lst:
-- take 2 [9, 3, 2, 1]
-- [9, 3]

-- drop n lst returns a list that is the same as lst except the first n elements are removed:
-- drop 2 [9, 3, 2, 1]
-- [2, 1]

-- sum lst returns the sum of a list of numbers:
-- sum [2, 10, -4]
-- 8

-- product lst returns the product of a list of numbers:
-- product [2, 10, -4]
-- -80

-- lst1 ++ lst2 appends two lists:
-- [2, 7] ++ [0, 0, 9]
-- [2, 7, 0, 0, 9]

-- [lo..hi] returns a list of numbers from lo to hi:
-- [1..5]
-- [1, 2, 3, 4, 5]
--------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------
-- Applying Functions
-- Calling and evaluating functions in haskell is a little different than most languages. Suppose function
-- g takes a single input. You call it on value x by writting g x. We say that g is applied to x, and the 
-- entire expression is a functoin application. No bracketes are needed, although we will sometimes write 
-- (g x) to prevent ambiguity.
-- Now suppose functon f takes three inputs. You call it by writting f a b c. Again, there are no brackets
-- needed, and spaces (not commas) are used to separate the inputs. The order ov evaluation is the same as
-- if we'd written (((f a) b) c). In other words, f a b c means first aply f to a, then apply the result of
-- that to b, and then apply the result of that to c. Function application is thus left associative.
-- Order of evaluation is especially important when you are dealing with multiple functions. suppose you want
-- to evaluate g(g(x)). In Haskell, you'd write g(g x). The brackets are necessary to force g x to be evaluated
-- first. If you wrote g g x, then haskell would call (g g) x, i.e., it would first apply g to g, then apply
-- the result of that to x.
--------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------
-- A Few Simple Function Definitions

-- returns 2*x
double x = x * x

-- returns 4 * x
quadruple x = double (double x)

-- returns n!
factorial n = product [1..n]

-- returns the average of a list of numbers
average ns = sum ns `div` length ns

-- returns a list with the first and last element
ends1 lst = [head lst, last lst]

-- another method
ends2 lst = [head lst] ++ [last lst]

-- Question: implement your own version of last called mylast that
-- returns the last element of a list without using last. Do it in two
-- different ways.

mylast1 lst = head (reverse lst)

mylast2 lst = drop (length lst - 1) lst

-- Question: Implement the standard haskell functon init lst, which returns
-- a copy of lst with the last element removed:
-- init "1234" -> "123"
-- do it in two different ways.

myinit1 lst = reverse (drop 1 (reverse lst))
-- or
myinit1other lst = reverse (tail (reverse lst))

myinit2 lst = take (length lst - 1) lst