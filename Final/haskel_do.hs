-- needed for random stuff:
import System.Random

main :: IO ()
main = do
    -- say "Hello, world"
    putStrLn "Hello, world"

    -- greet user
    putStrLn "Whats ur name?"
    name <- getLine
    putStrLn("Hello, " ++ name ++ "!")
    putStrLn "How many times should I print it?"
    times <- getLine
    let n = (read times) :: Int
    printTimes n name
    putStrLn "rolling a 6-sided die..."
    roll <- randomRIO (1, 6 :: Int)
    putStrLn ("You rolled: " ++ show roll)
    putStrLn "How many dice would you like to roll?"
    num <- getLine
    let n = (read num) :: Int
    rollN n
    putStrLn "Rolling until I get a 6..."
    rollUntilSix 1

printTimes :: Int -> String -> IO ()
printTimes n name = 
    if n <= 0
        then return ()
    else do
        putStrLn name
        printTimes (n-1) name

rollN :: Int -> IO ()
rollN n =
    if n <= 0
        then return ()
    else do
        roll <- randomRIO (1, 6 :: Int)
        putStrLn ("You rolled: " ++ show roll)
        rollN (n-1)

rollUntilSix :: Int -> IO ()
rollUntilSix n =
    do
    roll <- randomRIO (1, 6 :: Int)
    putStrLn ("You rolled: " ++ show roll)
    if (roll == 6) 
        then putStrLn ("Done after " ++ (show n) ++ " rolls")
    else
        rollUntilSix (n + 1)