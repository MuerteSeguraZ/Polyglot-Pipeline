{-# LANGUAGE OverloadedStrings #-}

import Data.Aeson
import qualified Data.ByteString.Lazy as B
import qualified Data.Aeson.Key as Key
import qualified Data.Aeson.KeyMap as KeyMap
import Data.Maybe (mapMaybe)

getAge :: Value -> Maybe Int
getAge (Object o) =
    case KeyMap.lookup (Key.fromString "age") o of
        Just (Number n) -> Just (round n)
        _ -> Nothing
getAge _ = Nothing

main :: IO ()
main = do
    input <- B.readFile "out_stage2.json"
    let decoded = decode input :: Maybe [Value]
    case decoded of
        Just values -> do
            let ages = mapMaybe getAge values
            let avg = fromIntegral (sum ages) / fromIntegral (length ages)
            writeFile "out_stage3.json" (show avg)
        Nothing -> putStrLn "Failed to decode JSON input."
