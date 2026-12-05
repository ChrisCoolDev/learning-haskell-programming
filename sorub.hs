notesFinales :: [(Int, Int)] -> (Int, Int)
notesFinales [] = (0, 0)
notesFinales ((note, coef):xs) =
    let(totalCoef, totalPon) = notesFinales xs
    in(coef+totalCoef, note*coef+totalPon)

main :: IO ()
main = do
    notes <- readLn :: IO [(Int, Int)]
    print (notesFinales notes)