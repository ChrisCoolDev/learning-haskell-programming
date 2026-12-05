-- EXAM 5 (Record syntax + Maybe + case..of + @ as-pattern)
-- 1) findAccount: find the Account whose accId == targetId (Nothing if not found).
-- 2) accountSummary: use case (findAccount targetId accs) of:
--    - Nothing -> "Not found"
--    - Just a  -> if active a then owner a ++ ": " ++ show (balance a) else "Inactive"
--
-- Example input:
-- 2
-- [Account 1 "Ali" 500 True, Account 2 "Sara" 1200 True, Account 3 "Tom" 0 False]
-- Expected output:
-- "Sara: 1200"

data Account = Account
    { accId   :: Int
    , owner   :: String
    , balance :: Int
    , active  :: Bool
    } deriving (Read, Show)

findAccount :: Int -> [Account] -> Maybe Account
findAccount targetId accs = undefined -- TODO

accountSummary :: Int -> [Account] -> String
accountSummary targetId accs = undefined -- TODO

main :: IO ()
main = do
    targetId <- readLn :: IO Int
    accs <- readLn :: IO [Account]
    print (accountSummary targetId accs)
