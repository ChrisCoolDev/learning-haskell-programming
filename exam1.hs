-- EXAM 1 (30 pts style - Recursion + Pattern Matching)
-- Return elements at indices 0, 3, 6, ... (keep first, skip next two).
-- Constraints: use ONLY recursion and pattern matching.
-- Do NOT use (!!), map, filter, or list comprehension.
--
-- Example input:  [10, 20, 30, 40, 50, 60, 70]
-- Expected output: [10,40,70]
-- Example input:  [1, 2]
-- Expected output: [1]

everyThird :: [Int] -> [Int]
everyThird [] = []
everyThird [x] = [x]
everyThird [x,y] = [x]
everyThird (x:_:_:xs) = x : everyThird xs 

main :: IO ()
main = do
    xs <- readLn :: IO [Int]
    print (everyThird xs)
