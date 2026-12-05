-- EXAM 2 (30 pts style - Custom data type + Pattern Matching + Recursion)
-- Calculate total severity score from a list of LogEntry:
-- - Error n : add 2 * n
-- - Warn n  : add n
-- - Info _  : add 0 (skip)
-- Constraints: use ONLY recursion and pattern matching on LogEntry.
-- Do NOT use map, filter, sum, or list comprehension.
--
-- Example input:  [Info "ok", Warn 5, Error 3, Info "done", Error 2]
-- Expected output: 15

data LogEntry = Info String | Warn Int | Error Int
    deriving (Read, Show)

severityScore :: [LogEntry] -> Int
severityScore [] = 0
severityScore (x:xs) =
    case x of 
        Error n -> (2*n) + severityScore xs
        Warn n -> n + severityScore xs
        Info _ -> severityScore xs

main :: IO ()
main = do
    logs <- readLn :: IO [LogEntry]
    print (severityScore logs)
