import Data.List (isInfixOf, isPrefixOf, reverse)
import System.IO (getLine)

main :: IO ()
main = do
  line <- getLine
  let compact = filter (/= ' ') line
  let value = between "\"value\":\"" "\"" compact
  let result = if "\"op\":\"echo\"" `isInfixOf` compact then value
               else if "\"op\":\"reverse\"" `isInfixOf` compact then reverse value
               else ""
  if "\"op\":\"error\"" `isInfixOf` compact
    then putStrLn "{\"ok\":false,\"engine\":\"haskell\",\"error\":\"requested_error\"}"
    else if null result
      then putStrLn "{\"ok\":false,\"engine\":\"haskell\",\"error\":\"unsupported_operation\"}"
      else putStrLn ("{\"ok\":true,\"engine\":\"haskell\",\"value\":\"" ++ result ++ "\"}")

between :: String -> String -> String -> String
between left right input = case dropWhile (not . isPrefixOf left) (tails input) of
  [] -> ""
  (x:_) -> takeWhile (/= head right) (drop (length left) x)

tails :: [a] -> [[a]]
tails [] = [[]]
tails xs@(_:rest) = xs : tails rest
