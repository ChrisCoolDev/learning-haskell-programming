negativeSquares :: [Int] -> [Int]
negativeSquares [] = []
negativeSquares (x:xs) 
    | x<0 = x*x:negativeSquares xs
    | otherwise = negativeSquares xs

main :: IO ()
main = do
    xs <- readLn :: IO [Int]
    print (negativeSquares xs)