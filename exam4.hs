-- EXAM 4 (40 pts style - Recursion returning a Tuple + let..in)
-- Given a list of exam scores [Int], return a tuple (passedCount, passedSum)
-- counting how many scores are >= 50 and their total sum.
-- Return (0, 0) for an empty list.
-- Constraints: use ONLY recursion, pattern matching, guards/if, and let..in.
-- Do NOT use length, sum, map, filter, fold, or helper functions.
--
-- Example input:  [40, 50, 75, 20, 100]
-- Expected output: (3,225)
-- Example input:  [10, 20]
-- Expected output: (0,0)

passStats :: [Int] -> (Int, Int)
passStats [] = (0,0)
passStats (x:xs) = 
    let(totalCount, totalSum) = passStats xs
    in if x >= 50
       then (1 + totalCount, x + totalSum)
       else (totalCount, totalSum)

main :: IO ()
main = do
    xs <- readLn :: IO [Int]
    print (passStats xs)
