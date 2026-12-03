promoBooks :: Int -> [(String, Int, Int, Bool)] -> [String]
promoBooks maxPages books = 
    map(\(titre, _, prix, _) -> titre ++ " (" ++ show (if prix-5<0 then 0 else prix-5) ++ "TL)")
        (filter(\(_,pages,_,dispo) -> dispo == True && pages <= maxPages) books)
    
main :: IO ()
main = do
    maxPages <- readLn :: IO Int
    books <- readLn :: IO [(String, Int, Int, Bool)]
    print (promoBooks maxPages books)