-- EXAM 3 (30 pts style - map + filter + tuples + String)
-- Each student is a tuple (name, hwScore, examScore).
-- Keep only students with hwScore >= 50 AND examScore >= minExam.
-- Format each kept student as: "<name>: <hwScore + examScore>"
-- Constraints: use map and filter. Do NOT use recursion or list comprehension.
--
-- Example input:
-- 60
-- [("Ali", 70, 80), ("Sara", 40, 90), ("Tom", 50, 55), ("Lina", 50, 60)]
-- Expected output:
-- ["Ali: 150","Lina: 110"]

qualifiedLabels :: Int -> [(String, Int, Int)] -> [String]
qalifiedLabels _ [] = []
qualifiedLabels minExam students = 
    map(\(name,hwScore,examScore) -> name ++ ": " ++ show (hwScore + examScore))
        (filter(\(_,hwScore, examScore) -> hwScore>=50 && examScore>=minExam) students)

main :: IO ()
main = do
    minExam <- readLn :: IO Int
    students <- readLn :: IO [(String, Int, Int)]
    print (qualifiedLabels minExam students)
