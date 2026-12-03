availableNames :: Int -> [(String, Int, Int)] -> [String]
availableNames budget products = 
    map(\(ad, _, _) -> ad ) 
        (filter(\(_, fiyat,stok) -> fiyat <= budget && stok > 0) products)


main :: IO ()
main = do
    budget <- readLn :: IO Int
    products <- readLn :: IO [(String, Int, Int)]
    print (availableNames budget products)