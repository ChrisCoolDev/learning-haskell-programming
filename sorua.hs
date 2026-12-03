data Item = Number Int | Text String
    deriving (Read, Show)

numbersOnly :: [Item] -> [Int]
numbersOnly [] = []
numbersOnly (x:xs) =
    case x of 
        Number x -> x : numbersOnly xs
        Text _ -> numbersOnly xs

main :: IO ()
main = do
    items <- readLn :: IO [Item]
    print (numbersOnly items)