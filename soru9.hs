-- Exercice 9 (Type data + case of + guards / if-then-else)
-- Prend une note minimale minScore et une liste de résultats Grade.
-- Garde uniquement les (Pass n) où n >= minScore, et renvoie "Pass: <n>".
-- Ignore Fail _ et Absent (ainsi que Pass n si n < minScore).
--
-- Exemple d'entrée :
-- 12
-- [Pass 15, Fail 8, Absent, Pass 10, Pass 12]
-- Sortie attendue :
-- ["Pass: 15","Pass: 12"]

data Grade = Pass Int | Fail Int | Absent
    deriving (Read, Show)

passedLabels :: Int -> [Grade] -> [String]
passedLabels = undefined

main :: IO ()
main = do
    minScore <- readLn :: IO Int
    grades <- readLn :: IO [Grade]
    print (passedLabels minScore grades)
