-- Every expression in haskell has a type, and types are checked before a program runs. This is called
-- static type checking. Haskell is a type safe language in the sense that there will never be a type
-- error during the evaluation of an expression.

-- Type inference
-- Haskell also uses type inference to determine the type of a value without the programmer needing
-- to explicitly write the type. This is one of the things that makes haskell programs so consice.
-- For instance, suppose f is a function that maps an argument of type a to a result of type b. We 
-- write f :: a -> b to indicate this. Suppose also that e is some expression of type a, i.e., 
-- e :: a. Then if a is applied to e, written f e, then the result is of type b. In other words,
-- f e :: b

-- function application is summed up by this rule:    
-- Given: f :: a -> b  and  e :: a
-------------------------------------
-- Therefore:         f e :: b

-- For example, since not :: Bool->Bool and True :: Bool, this rule lets haskell automatically infer 
-- that not True has the type Bool, i.e., not True :: Bool.
-- It can also help us find type errors. For example, 3 is not of type Bool, and so not 3 contains
-- a type error. Haskell catches type errors before it evaluates the expression.
---------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------
-- Some basic Haskell Types
-- haskell types always start with a capital letter. Here are a few basic ones that you should know.
-- Bool, logical values True and False
-- Char, single unicode characters such as 'a', 'A', '8', '\n', ...
-- String, sequence of chars such as "", "cat", "hello\nworld", ...
-- Int, fixed precision integers from -2**63 to 2**63 - 1 (assuming 64 bits). You can write 25 :: Int
-- for example to force 25 to be an Int instead of some other arbitrary numeric type.
-- Integer, arbitrary-precision integers, i.e., integers that can be as big as you need; 25 :: Integer
-- forces 25 to be of type integer
-- Float, single-precision floating-point numbers, e.g., 1.3, -0.002, 3.14, ...
-- Double, double-precision floating-point numbers; they are like Floats but with more digits of accuracy.
---------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------
-- List Types
-- A haskell list is a sequence of 0 or more elements of the same type.
-- e.g, [False, False, True] :: [Bool]
-- [["one", "two"], ["three"]] :: [[String]]
----------------------------------------------------------------------------------------------------
----------------------------------------------------------------------------------------------------
-- Function types
-- A function is a mapping from one type to another. a -> b is the type of a function that takes a value
-- of type a as input and returns a value of type b as output. For example:
-- not :: Bool -> Bool
-- even :: Int -> Bool
add :: (Int, Int) -> Int -- type signature
add (x, y) = x + y

-- A functoin that returns a result for all values of its input type is called a total function. For example,
-- add from above is total. Haskell does not requre functions to be total, i.e., some input values to a 
-- function could have an undefined result:
-- head []
-- *** Exception: Prelude.head: empty list
-- head returns the first element of a list. But the empty list [] has no elements, so head [] causes an
-- error.
-----------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------
-- Curried functions ltr