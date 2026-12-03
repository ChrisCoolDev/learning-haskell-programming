data Item = Number Int | Text String
    deriving (Read, Show)

numbersOnly :: [Item] -> [Int]
numbersOnly [] = []
numbersOnly (Number n:xs) = n : numbersOnly xs
numbersOnly (_:xs) = numbersOnly xs

main :: IO ()
main = do
    items <- readLn :: IO [Item]
    print (numbersOnly items)